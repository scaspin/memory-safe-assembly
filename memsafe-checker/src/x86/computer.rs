use crate::common::*;
use crate::machine::*;
use crate::widening::multiple_of;
use crate::x86::instruction_parser::*;
use std::collections::{BTreeMap, BTreeSet};
use std::fmt;
use std::rc::Rc;
use z3::*;

mod flags;
mod instructions;
pub use instructions::BIT_SCAN;
mod machine;
mod memory;

pub const GPR_COUNT: usize = 16;
pub const VECTOR_COUNT: usize = 32;
pub const MASK_COUNT: usize = 8;

pub const ARGUMENT_REGISTERS: [usize; 6] = [RDI, RSI, RDX, RCX, 8, 9];

const EXTERNAL_REGIONS: [(&str, i64); 1] = [("OPENSSL_ia32cap_P", 40)];

pub const STACK: &str = "sp";
pub const ENTRY_STACK_ADDRESS: &str = "entry_stack_address";
pub const ENTRY_STACK_ALIGNMENT: i64 = 16;
pub const ENTRY_STACK_PHASE: i64 = 8;
const WIDEST_ENTRY_PHASE_SPLIT: i64 = 128;
pub const RETURN: &str = "return";
pub const RETURN_TO: &str = "return_to";
pub const RETURN_ADDRESS_BYTES: i64 = 8;
pub const SYSV_RED_ZONE: i64 = 128;

pub type DwordInterval = (AbstractExpression, AbstractExpression);
pub type DwordLaneBounds = Box<[Option<DwordInterval>; VECTOR_COUNT]>;

#[derive(Clone)]
pub struct X86_64 {
    pub registers: [RegisterValue; GPR_COUNT],
    loaded: [bool; GPR_COUNT],
    pub vectors: Box<[RegisterValue; VECTOR_COUNT]>,
    upper_qwords: Box<[RegisterValue; VECTOR_COUNT]>,
    dword_lane_bounds: DwordLaneBounds,
    pub masks: [RegisterValue; MASK_COUNT],
    zero: Option<FlagValue>,
    neg: Option<FlagValue>,
    carry: Option<FlagValue>,
    overflow: Option<FlagValue>,
    pub memory: BTreeMap<String, MemorySafeRegion>,
    pub memory_labels: BTreeMap<String, (String, i64)>,
    code_labels: Rc<BTreeSet<String>>,
    select_definitions: SelectDefinitions,
    pointer_elements: BTreeMap<String, String>,
    fresh_bounds: Vec<ast::Bool>,
    element_ranges: BTreeMap<String, Vec<ElementRange>>,
    symbols_bounding_counter: BTreeMap<String, Vec<String>>,
    element_facts: ElementFacts,
    write_journal: Vec<CellWrite>,
    blind_stack_writes: Vec<(AbstractExpression, i64, i64)>,
    stack_frames: BTreeSet<String>,
    offset_frames: BTreeMap<String, String>,
    frame_positions: BTreeMap<String, AbstractExpression>,
    pending_path_checks: std::cell::RefCell<crate::computer::PendingPathChecks>,
    current_line: usize,
    rw_queue: Vec<MemoryAccess>,
    unknown_counter: usize,
    stack_top: i64,
    pub solver: EmptiedOnClone,
}

impl fmt::Debug for X86_64 {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        writeln!(f, "registers {:#?}", &self.registers)?;
        write!(f, "vector registers {:?}", &self.vectors)
    }
}

impl Default for X86_64 {
    fn default() -> Self {
        Self::new()
    }
}

fn unknown() -> RegisterValue {
    RegisterValue::new(RegisterKind::Number, None, 0)
}

impl X86_64 {
    pub fn new() -> X86_64 {
        let registers = std::array::from_fn(|i| {
            if i == RSP {
                RegisterValue::new_empty(STACK)
            } else {
                RegisterValue::new_empty(&register_name(&gpr(i, 8)))
            }
        });

        let solver = Solver::new();
        let max = ast::Int::from_i64(i64::MAX);
        let stack_max = ast::Int::new_const("MAX");
        solver.assert(stack_max.ge(&max));
        let entry_address = ast::Int::new_const(ENTRY_STACK_ADDRESS);
        solver.assert(
            entry_address
                .modulo(ast::Int::from_i64(ENTRY_STACK_ALIGNMENT))
                .eq(ast::Int::from_i64(ENTRY_STACK_PHASE)),
        );

        let mut memory = BTreeMap::new();
        let mut stack = MemorySafeRegion::new(abstract_of("MAX"), RegionType::RW);
        stack.insert_sized(0, RegisterValue::new_empty(RETURN), 8);
        memory.insert(STACK.to_string(), stack);
        for (name, length) in EXTERNAL_REGIONS {
            memory.insert(
                name.to_string(),
                MemorySafeRegion::new(AbstractExpression::Immediate(length), RegionType::READ),
            );
        }

        X86_64 {
            registers,
            loaded: [false; GPR_COUNT],
            vectors: Box::new(std::array::from_fn(|_| unknown())),
            upper_qwords: Box::new(std::array::from_fn(|_| unknown())),
            dword_lane_bounds: Box::new(std::array::from_fn(|_| None)),
            masks: std::array::from_fn(|_| unknown()),
            zero: None,
            neg: None,
            carry: None,
            overflow: None,
            memory,
            memory_labels: BTreeMap::new(),
            code_labels: Rc::default(),
            select_definitions: BTreeMap::new(),
            pointer_elements: BTreeMap::new(),
            fresh_bounds: Vec::new(),
            element_ranges: BTreeMap::new(),
            symbols_bounding_counter: BTreeMap::new(),
            element_facts: Rc::default(),
            write_journal: Vec::new(),
            blind_stack_writes: Vec::new(),
            stack_frames: BTreeSet::new(),
            offset_frames: BTreeMap::new(),
            frame_positions: BTreeMap::new(),
            pending_path_checks: std::cell::RefCell::default(),
            current_line: 0,
            rw_queue: Vec::new(),
            unknown_counter: 0,
            stack_top: 8,
            solver: EmptiedOnClone::new(solver),
        }
    }

    pub fn get_state(&self) -> MachineState {
        let mut registers = self.registers.to_vec();
        registers.extend(self.vectors.iter().cloned());
        registers.extend(self.masks.iter().cloned());
        registers.extend(self.upper_qwords.iter().cloned());
        (
            registers,
            self.zero.clone(),
            self.neg.clone(),
            self.carry.clone(),
            self.overflow.clone(),
        )
    }

    pub fn set_state(&mut self, state: MachineState) {
        let (registers, zero, neg, carry, overflow) = state;
        for (i, r) in registers.into_iter().enumerate() {
            self.set_register_at(i, r);
        }
        self.set_flags([zero, neg, carry, overflow]);
    }

    pub fn set_register_at(&mut self, index: usize, value: RegisterValue) {
        if index < GPR_COUNT {
            self.registers[index] = value;
        } else if index < GPR_COUNT + VECTOR_COUNT {
            let index = index - GPR_COUNT;
            if self.vectors[index] != value {
                self.set_vector(index, value);
            }
        } else if index < GPR_COUNT + VECTOR_COUNT + MASK_COUNT {
            self.masks[index - GPR_COUNT - VECTOR_COUNT] = value;
        } else {
            self.upper_qwords[index - GPR_COUNT - VECTOR_COUNT - MASK_COUNT] = value;
        }
    }

    pub fn set_vector(&mut self, index: usize, value: RegisterValue) {
        self.vectors[index] = value;
        self.upper_qwords[index] = unknown();
        self.dword_lane_bounds[index] = None;
    }

    pub fn upper_qword(&self, index: usize) -> RegisterValue {
        self.upper_qwords[index].clone()
    }

    pub fn set_upper_qword(&mut self, index: usize, value: RegisterValue) {
        self.upper_qwords[index] = value;
    }

    pub fn dword_lane_bounds(&self) -> DwordLaneBounds {
        self.dword_lane_bounds.clone()
    }

    pub fn set_dword_lane_bounds(&mut self, bounds: DwordLaneBounds) {
        self.dword_lane_bounds = bounds;
    }

    pub fn keep_invariant_dword_lanes(
        &mut self,
        previous: &DwordLaneBounds,
        current: DwordLaneBounds,
    ) {
        for (index, (before, now)) in previous.iter().zip(current.iter()).enumerate() {
            if before.is_some() && before == now && self.dword_lane_bounds[index].is_none() {
                self.dword_lane_bounds[index] = now.clone();
            }
        }
    }

    pub fn dword_lanes(&self, index: usize) -> Option<&DwordInterval> {
        self.dword_lane_bounds[index].as_ref()
    }

    pub fn bound_dword_lanes(&mut self, index: usize, interval: DwordInterval) {
        self.dword_lane_bounds[index] = Some(interval);
    }

    pub fn register_at(&self, index: usize) -> RegisterValue {
        if index < GPR_COUNT {
            self.registers[index].clone()
        } else if index < GPR_COUNT + VECTOR_COUNT {
            self.vectors[index - GPR_COUNT].clone()
        } else if index < GPR_COUNT + VECTOR_COUNT + MASK_COUNT {
            self.masks[index - GPR_COUNT - VECTOR_COUNT].clone()
        } else {
            self.upper_qwords[index - GPR_COUNT - VECTOR_COUNT - MASK_COUNT].clone()
        }
    }

    pub fn set_flags(&mut self, flags: [Option<FlagValue>; 4]) {
        let [zero, neg, carry, overflow] = flags;
        self.zero = zero;
        self.neg = neg;
        self.carry = carry;
        self.overflow = overflow;
    }

    pub fn fresh(&mut self, what: &str) -> AbstractExpression {
        let n = self.unknown_counter;
        self.unknown_counter += 1;
        AbstractExpression::Abstract(format!("{what}_{n}"))
    }

    pub fn bound_fresh(&mut self, fact: ast::Bool) {
        self.solver.assert(&fact);
        self.fresh_bounds.push(fact);
    }

    pub fn unknown_within(&mut self, value: RegisterValue, high: i64) -> RegisterValue {
        if high < 0 {
            return value;
        }
        self.unknown_at_most(value, AbstractExpression::Immediate(high))
    }

    pub fn unknown_between(
        &mut self,
        low: AbstractExpression,
        high: AbstractExpression,
    ) -> RegisterValue {
        let bounded = generate_expression(
            "atmost",
            generate_expression("atleast", self.fresh("element"), low),
            high,
        );
        RegisterValue::new(RegisterKind::RegisterBase, Some(bounded), 0)
    }

    pub fn unknown_at_most(
        &mut self,
        value: RegisterValue,
        high: AbstractExpression,
    ) -> RegisterValue {
        let exact = value.kind == RegisterKind::Immediate
            || value.base.as_ref().is_some_and(|b| {
                value.kind == RegisterKind::RegisterBase && is_exactly_translatable(b)
            });
        if exact {
            return value;
        }
        let bounded = generate_expression(
            "atmost",
            generate_expression(
                "atleast",
                self.fresh("field"),
                AbstractExpression::Immediate(0),
            ),
            high,
        );
        RegisterValue::new(RegisterKind::RegisterBase, Some(bounded), 0)
    }

    pub fn unknown_of_bits(&mut self, value: RegisterValue, bits: i64) -> RegisterValue {
        if !(1..=62).contains(&bits) {
            return value;
        }
        self.unknown_within(value, (1i64 << bits) - 1)
    }

    pub fn fingerprint(&self, with_flags: bool) -> String {
        use std::fmt::Write;
        let mut out = format!(
            "{:?}|{:?}|{:?}|{:?}|{:?}|{:?}|",
            self.registers,
            self.loaded,
            self.vectors,
            self.upper_qwords,
            self.dword_lane_bounds,
            self.masks
        );
        if with_flags {
            let _ = write!(
                out,
                "{:?}{:?}{:?}{:?}|",
                self.zero, self.neg, self.carry, self.overflow
            );
        }
        let _ = write!(
            out,
            "{:?}|{:?}|{:?}|{:?}|{:?}|{:?}|{}|{}",
            self.memory,
            self.select_definitions,
            self.symbols_bounding_counter,
            self.write_journal,
            self.blind_stack_writes,
            self.rw_queue,
            self.unknown_counter,
            self.stack_top,
        );
        out
    }

    pub fn read_gpr(&self, index: usize, width: i64, high: bool) -> RegisterValue {
        let whole = self.registers[index].clone();
        if width >= 8 {
            return whole;
        }
        if high {
            return narrow(&whole, width, high);
        }
        self.narrow_checked(&whole, width)
    }

    fn select_within(&self, expression: &AbstractExpression, modulus: i64) -> bool {
        let AbstractExpression::Abstract(name) = expression else {
            return false;
        };
        self.select_definitions
            .get(name)
            .is_some_and(|(_, taken, otherwise)| {
                [taken, otherwise]
                    .iter()
                    .all(|arm| syntactically_within(arm, modulus as i128))
            })
    }

    pub fn narrow_checked(&self, value: &RegisterValue, width: i64) -> RegisterValue {
        if width >= 8 || value.kind != RegisterKind::RegisterBase {
            return narrow(value, width, false);
        }
        let narrowed = narrow(value, width, false);
        if narrowed.kind == RegisterKind::Immediate
            || crate::widening::wrapped_parts(&value.expression())
                .is_some_and(|(_, _, modulus)| modulus == 1i64 << (width * 8))
        {
            return narrowed;
        }
        if syntactically_within(&value.expression(), 1i128 << (width * 8)) {
            return value.clone();
        }
        let Some(v) = expression_to_ast(value.expression()) else {
            return narrow(value, width, false);
        };
        let limit = ast::Int::from_i64(1i64 << (width * 8));
        let outside = ast::Bool::or(&[&v.lt(ast::Int::from_i64(0)), &v.ge(&limit)]);
        if check(&self.solver, &[outside]) == SatResult::Unsat {
            value.clone()
        } else {
            narrow(value, width, false)
        }
    }

    pub fn write_gpr(&mut self, index: usize, width: i64, high: bool, value: RegisterValue) {
        self.loaded[index] = false;
        let value = if width < 8
            && value.kind == RegisterKind::RegisterBase
            && value.expression().size() > crate::computer::MAX_EXPRESSION_NODES
        {
            self.unknown_of_bits(unknown(), width * 8)
        } else {
            value
        };
        match width {
            8 => self.registers[index] = value,
            4 => self.registers[index] = self.narrow_checked(&value, 4),
            _ => {
                let value = if value.kind == RegisterKind::Number {
                    self.unknown_of_bits(value, width * 8)
                } else {
                    value
                };
                let old = self.registers[index].clone();
                let merged = match (old.kind.clone(), value.kind.clone()) {
                    (RegisterKind::Immediate, RegisterKind::Immediate) => {
                        let bits = width * 8;
                        let shift = if high { 8 } else { 0 };
                        let mask = ((1i64 << bits) - 1) << shift;
                        RegisterValue::new_imm(
                            (old.offset & !mask) | ((value.offset << shift) & mask),
                        )
                    }
                    (old_kind, new_kind)
                        if !high
                            && old_kind != RegisterKind::Number
                            && new_kind != RegisterKind::Number =>
                    {
                        let modulus = AbstractExpression::Immediate(1i64 << (width * 8));
                        let whole = old.expression();
                        let kept = match split_at_modulus(&whole, 1i64 << (width * 8)) {
                            Some((kept, _)) => kept,
                            None => generate_expression(
                                "-",
                                whole.clone(),
                                generate_expression("%", whole, modulus.clone()),
                            ),
                        };
                        let low = value.expression();
                        let low = if reduced_below(&low, 1i64 << (width * 8))
                            || self.select_within(&low, 1i64 << (width * 8))
                        {
                            low
                        } else {
                            generate_expression("%", low, modulus.clone())
                        };
                        settled(RegisterValue::new(
                            RegisterKind::RegisterBase,
                            Some(generate_expression("+", kept, low)),
                            0,
                        ))
                    }
                    (RegisterKind::Number, new_kind)
                        if !high && new_kind != RegisterKind::Number =>
                    {
                        let modulus = AbstractExpression::Immediate(1i64 << (width * 8));
                        let unknown_high_part = generate_expression(
                            "*",
                            generate_expression("/", old.expression(), modulus.clone()),
                            modulus.clone(),
                        );
                        RegisterValue::new(
                            RegisterKind::RegisterBase,
                            Some(generate_expression(
                                "+",
                                unknown_high_part,
                                generate_expression("%", value.expression(), modulus),
                            )),
                            0,
                        )
                    }
                    _ => unknown(),
                };
                self.registers[index] = settled(merged);
            }
        }
    }

    pub fn mark_loaded(&mut self, destination: &Operand) {
        if let Some(Register::Gpr { index, .. }) = destination.register() {
            self.loaded[index] = true;
        }
    }

    pub fn get_register(&self, register: &Operand) -> RegisterValue {
        match register {
            Operand::Register(Register::Gpr { index, width, high }) => {
                self.read_gpr(*index, *width, *high)
            }
            Operand::Register(Register::Vector { index, .. }) => self.vectors[*index].clone(),
            Operand::Register(Register::Mask(k)) => self.masks[*k].clone(),
            Operand::Immediate(v) => RegisterValue::new_imm(*v),
            _ => unknown(),
        }
    }

    pub fn set_register(
        &mut self,
        register: &Operand,
        kind: RegisterKind,
        base: Option<AbstractExpression>,
        offset: i64,
    ) {
        let value = RegisterValue::new(kind, base, offset);
        match register {
            Operand::Register(Register::Gpr { index, width, high }) => {
                self.write_gpr(*index, *width, *high, value)
            }
            Operand::Register(Register::Vector { index, .. }) => self.set_vector(*index, value),
            Operand::Register(Register::Mask(k)) => self.masks[*k] = value,
            other => log::error!("cannot set {other:?} as a register"),
        }
    }

    pub fn set_immediate(&mut self, register: String, value: u64) {
        match parse_register(&register) {
            Some(r) => self.set_register(
                &Operand::Register(r),
                RegisterKind::Immediate,
                None,
                value as i64,
            ),
            None => log::error!("no register named {register}"),
        }
    }

    pub fn set_abstract(&mut self, register: String, value: AbstractExpression) {
        match parse_register(&register) {
            Some(r) => self.set_register(
                &Operand::Register(r),
                RegisterKind::RegisterBase,
                Some(value),
                0,
            ),
            None => log::error!("no register named {register}"),
        }
    }

    pub fn set_argument(&mut self, index: usize, value: AbstractExpression) {
        let value = RegisterValue::new(RegisterKind::RegisterBase, Some(value), 0);
        if let Some(register) = ARGUMENT_REGISTERS.get(index) {
            self.registers[*register] = value;
        } else {
            let slot = 8 * (index as i64 - ARGUMENT_REGISTERS.len() as i64 + 1);
            self.stack_top = self.stack_top.max(slot + 8);
            self.memory
                .get_mut(STACK)
                .expect("stack region created at startup")
                .insert_sized(slot, value, 8);
        }
    }

    pub fn substitute_symbol(&mut self, symbol: &str, value: &AbstractExpression) {
        for i in 0..GPR_COUNT + 2 * VECTOR_COUNT + MASK_COUNT {
            if let Some(register) = respelled(&self.register_at(i), symbol, value) {
                self.set_register_at(i, register);
            }
        }
        for flag in [
            &mut self.zero,
            &mut self.neg,
            &mut self.carry,
            &mut self.overflow,
        ] {
            if let Some(FlagValue::Abstract(comparison)) = flag {
                *comparison = comparison_respelled(comparison, symbol, value);
            }
        }
    }
}

fn settled(value: RegisterValue) -> RegisterValue {
    match (&value.kind, &value.base) {
        (RegisterKind::RegisterBase, Some(AbstractExpression::Immediate(constant))) => {
            RegisterValue::new_imm(constant.wrapping_add(value.offset))
        }
        _ => value,
    }
}

fn reduced_below(expression: &AbstractExpression, modulus: i64) -> bool {
    matches!(expression, AbstractExpression::Expression(op, _, divisor)
        if op == "%" && matches!(**divisor, AbstractExpression::Immediate(d) if d == modulus))
        || syntactically_within(expression, modulus as i128)
}

fn split_at_modulus(
    whole: &AbstractExpression,
    modulus: i64,
) -> Option<(AbstractExpression, AbstractExpression)> {
    if syntactically_within(whole, modulus as i128) {
        return Some((AbstractExpression::Immediate(0), whole.clone()));
    }
    let AbstractExpression::Expression(op, left, right) = whole else {
        return None;
    };
    if op != "+" {
        return None;
    }
    if multiple_of(left, modulus) && reduced_below(right, modulus) {
        Some(((**left).clone(), (**right).clone()))
    } else if multiple_of(right, modulus) && reduced_below(left, modulus) {
        Some(((**right).clone(), (**left).clone()))
    } else {
        None
    }
}

pub fn narrow(value: &RegisterValue, width: i64, high: bool) -> RegisterValue {
    if width >= 8 {
        return value.clone();
    }
    let bits = width * 8;
    match value.kind {
        RegisterKind::Number => value.clone(),
        RegisterKind::Immediate => {
            let shifted = if high {
                value.offset >> 8
            } else {
                value.offset
            };
            RegisterValue::new_imm(shifted.rem_euclid(1i64 << bits))
        }
        RegisterKind::RegisterBase => {
            let whole = value.expression();
            if !high
                && let Some((_, low, modulus)) = crate::widening::wrapped_parts(&whole)
                && modulus == 1i64 << bits
            {
                return settled(RegisterValue::new(RegisterKind::RegisterBase, Some(low), 0));
            }
            let whole = if high {
                generate_expression("/", whole, AbstractExpression::Immediate(256))
            } else {
                whole
            };
            settled(RegisterValue::new(
                RegisterKind::RegisterBase,
                Some(generate_expression(
                    "%",
                    whole,
                    AbstractExpression::Immediate(1i64 << bits),
                )),
                0,
            ))
        }
    }
}

pub fn sign_extend(value: &RegisterValue, width: i64) -> RegisterValue {
    if width >= 8 {
        return value.clone();
    }
    let bits = width * 8;
    let half = 1i64 << (bits - 1);
    match value.kind {
        RegisterKind::Number => value.clone(),
        RegisterKind::Immediate => {
            let low = value.offset.rem_euclid(1i64 << bits);
            RegisterValue::new_imm(if low >= half {
                low - (1i64 << bits)
            } else {
                low
            })
        }
        RegisterKind::RegisterBase => {
            let shifted =
                generate_expression("+", value.expression(), AbstractExpression::Immediate(half));
            let wrapped =
                generate_expression("%", shifted, AbstractExpression::Immediate(1i64 << bits));
            RegisterValue::new(
                RegisterKind::RegisterBase,
                Some(generate_expression(
                    "-",
                    wrapped,
                    AbstractExpression::Immediate(half),
                )),
                0,
            )
        }
    }
}

#[cfg(test)]
mod tests;
