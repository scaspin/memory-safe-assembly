use crate::machine::*;
use crate::x86::computer::*;

fn operand_names_gpr(operand: &Operand, register: usize) -> bool {
    let names =
        |r: &Option<Register>| matches!(r, Some(Register::Gpr { index, .. }) if *index == register);
    match operand {
        Operand::Register(Register::Gpr { index, .. }) => *index == register,
        Operand::Memory(memory) => names(&memory.base) || names(&memory.index),
        _ => false,
    }
}

const STRING_STEMS: [&str; 7] = ["movs", "stos", "lods", "cmps", "scas", "ins", "outs"];

fn implicit_gprs(instruction: &Instruction) -> Option<&'static [usize]> {
    let m = instruction.mnemonic.as_str();
    let repeated = instruction.prefixes.iter().any(|p| p.starts_with("rep"));
    let string = STRING_STEMS
        .iter()
        .any(|stem| m == *stem || (m.starts_with(stem) && m.len() == stem.len() + 1));
    if (repeated && m != "ret") || string {
        return Some(&[RAX, RCX, RSI, RDI]);
    }
    Some(match m {
        "mul" | "div" | "idiv" | "cqo" | "cqto" | "cdq" | "cltd" | "cwd" | "cwtd" | "cbw"
        | "cbtw" | "cwde" | "cwtl" | "cdqe" | "cltq" | "in" | "out" => &[RAX, RDX],
        "imul" if instruction.operands.len() == 1 => &[RAX, RDX],
        "ret" => &[RAX, RDX],
        "mulx" => &[RDX],
        "cmpxchg" => &[RAX],
        "cmpxchg8b" | "cmpxchg16b" => &[RAX, RCX, RDX, RBX],
        "cpuid" | "rdtsc" | "rdtscp" | "rdpid" | "xgetbv" | "monitor" | "mwait" => &[RAX, RCX, RDX],
        "pcmpestri" | "pcmpestrm" | "vpcmpestri" | "vpcmpestrm" => &[RAX, RDX],
        "loop" | "loope" | "loopne" | "loopz" | "loopnz" | "jrcxz" | "jecxz" => &[RCX],
        "xlat" | "xlatb" => &[RAX, RBX],
        "leave" => &[RBP],
        "maskmovdqu" | "vmaskmovdqu" => &[RDI],
        "syscall" | "sysenter" | "int" | "int3" | "rdmsr" | "wrmsr" | "xsave" | "xrstor"
        | "xsaveopt" | "xsavec" | "xrstors" | "xsaves" => return None,
        _ if m.starts_with("bums.") => return None,
        _ => &[],
    })
}

fn writes_its_destination_only(instruction: &Instruction) -> bool {
    let m = instruction.mnemonic.as_str();
    let stem = m.strip_prefix('v').unwrap_or(m);
    matches!(
        m,
        "mov"
            | "movabs"
            | "lea"
            | "pop"
            | "rdrand"
            | "rdseed"
            | "pext"
            | "pdep"
            | "andn"
            | "bzhi"
            | "bextr"
            | "shlx"
            | "shrx"
            | "sarx"
            | "rorx"
            | "popcnt"
            | "lzcnt"
            | "tzcnt"
            | "blsi"
            | "blsr"
            | "blsmsk"
    ) || m.starts_with("movzx")
        || m.starts_with("movsx")
        || (m == "imul" && instruction.operands.len() == 3)
        || matches!(
            stem,
            "movd"
                | "movq"
                | "pextrb"
                | "pextrw"
                | "pextrd"
                | "pextrq"
                | "pmovmskb"
                | "movmskps"
                | "movmskpd"
        )
        || m.starts_with("cvt") && m.contains("2si")
        || m.starts_with("vcvt") && m.contains("2si")
        || (m.starts_with("kmov") && instruction.operands.len() == 2)
}

fn is_label(text: &str) -> bool {
    text.strip_suffix(':')
        .is_some_and(|l| !l.is_empty() && !l.contains(char::is_whitespace) && !l.contains('"'))
}

fn strip_comment(line: &str) -> String {
    let mut text = line.to_string();
    while let Some(start) = text.find("/*") {
        match text[start..].find("*/") {
            Some(end) => text.replace_range(start..start + end + 2, " "),
            None => {
                text.truncate(start);
                break;
            }
        }
    }
    let mut in_string = false;
    let bytes = text.as_bytes();
    for (i, c) in text.char_indices() {
        match c {
            '"' => in_string = !in_string,
            '#' if !in_string => return text[..i].trim().to_string(),
            '/' if !in_string && bytes.get(i + 1) == Some(&b'/') => {
                return text[..i].trim().to_string();
            }
            _ => (),
        }
    }
    text.trim().to_string()
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Context {
    Code,
    Uncertain,
}

const DATA_DIRECTIVES: [&str; 14] = [
    ".long", ".quad", ".value", ".short", ".word", ".int", ".octa", ".asciz", ".ascii", ".string",
    ".zero", ".space", ".skip", ".hword",
];

fn ends_block(text: &str) -> bool {
    let opcode = text.split_whitespace().next().unwrap_or_default();
    matches!(opcode, "ret" | "retq" | "jmp" | "jmpq" | "ud2" | "hlt")
}

fn condition_code<'a>(mnemonic: &'a str, stem: &str) -> Option<&'a str> {
    mnemonic
        .strip_prefix(stem)
        .filter(|cc| CONDITION_CODES.contains(cc))
}

impl Instruction {
    fn target(&self) -> Option<&str> {
        match self.operands.first() {
            Some(Operand::Label(label)) => Some(label),
            _ => None,
        }
    }

    fn may_select(&self) -> bool {
        let m = self.mnemonic.as_str();
        condition_code(m, "cmov").is_some()
            || condition_code(m, "set").is_some()
            || matches!(m, "adc" | "sbb" | "tzcnt" | "bsf")
    }
}

impl MachineInstruction for Instruction {
    type Operand = Operand;
    const FIXED_WIDTH: Option<usize> = None;

    fn statements(lines: Vec<String>) -> Vec<String> {
        let mut out = Vec::new();
        let mut context = Context::Uncertain;
        for line in lines {
            let text = strip_comment(&line);
            let statements: Vec<String> = if text.starts_with('.') || !text.contains(';') {
                vec![text]
            } else {
                text.split(';').map(|s| s.trim().to_string()).collect()
            };
            for text in statements {
                if text.is_empty() || is_label(&text) {
                    out.push(text);
                    continue;
                }
                if let Some(bytes) = byte_values(&text) {
                    let decoded = decode_encoded(&bytes);
                    let exact = decoded
                        .as_deref()
                        .is_some_and(|d| !d.starts_with("bums.encoded_memory_access"));
                    match (context, decoded) {
                        (Context::Code, Some(instruction)) => out.push(instruction),
                        (Context::Code, None) => {
                            out.push(format!("bums.encoded_unknown {}", &text[5..].trim()))
                        }
                        (Context::Uncertain, Some(instruction)) if exact => {
                            context = Context::Code;
                            out.push(instruction);
                        }
                        _ => out.push(text),
                    }
                    if let Some(last) = out.last()
                        && ends_block(last)
                    {
                        context = Context::Uncertain;
                    }
                    continue;
                }
                if text.starts_with('.') {
                    let directive = text.split_whitespace().next().unwrap_or_default();
                    if DATA_DIRECTIVES.contains(&directive)
                        || directive.contains("align")
                        || matches!(directive, ".text" | ".data" | ".section" | ".previous")
                    {
                        context = Context::Uncertain;
                    }
                    out.push(text);
                    continue;
                }
                context = if ends_block(&text) {
                    Context::Uncertain
                } else {
                    Context::Code
                };
                out.push(text);
            }
        }
        out
    }

    fn alignment(directive: &str, argument: i64) -> Option<i64> {
        match directive {
            ".p2align" => (0..32).contains(&argument).then(|| 1 << argument),
            ".align" | ".balign" => Some(argument.max(1)),
            _ => None,
        }
    }

    fn item_width(directive: &str) -> Option<i64> {
        match directive {
            ".byte" => Some(1),
            ".value" | ".short" | ".word" | ".hword" | ".2byte" => Some(2),
            ".long" | ".int" | ".4byte" => Some(4),
            ".quad" | ".8byte" => Some(8),
            ".octa" => Some(16),
            _ => None,
        }
    }

    fn parse(text: String) -> Self {
        Instruction::new(text)
    }

    fn label(&self) -> Option<&str> {
        self.is_label().then_some(self.opcode.as_str())
    }

    fn opcode(&self) -> &str {
        &self.opcode
    }

    fn call_target(&self) -> Option<&str> {
        (self.mnemonic == "call").then(|| self.target()).flatten()
    }

    fn flow(&self) -> Flow<'_> {
        let m = self.mnemonic.as_str();
        let target = self.target();
        match m {
            _ if self.is_label() => Flow::Next,
            "ret" => Flow::Return,
            "ud2" | "int3" | "hlt" => Flow::Trap,
            "call" => Flow::Call,
            "jmp" => target.map_or(Flow::Indirect, Flow::Jump),
            "jrcxz" | "jecxz" | "loop" => target.map_or(Flow::Indirect, Flow::Branch),
            "bums.jump_table" => Flow::Indirect,
            _ if condition_code(m, "j").is_some() => target.map_or(Flow::Indirect, Flow::Branch),
            _ => Flow::Next,
        }
    }

    fn is_straight_line(&self) -> bool {
        !self.is_label() && self.flow() == Flow::Next && !self.may_select()
    }

    const TRACKED_REGISTERS: usize = GPR_COUNT;

    fn data_only(&self) -> bool {
        const DATA_MNEMONICS: &[&str] = &[
            "mov", "movzxb", "movzxw", "movsxb", "movsxw", "movsxl", "lea", "add", "sub", "adc",
            "sbb", "and", "or", "xor", "not", "neg", "inc", "dec", "shl", "sal", "shr", "sar",
            "rol", "ror", "cmp", "test", "bswap", "imul",
        ];
        let m = self.mnemonic.as_str();
        let listed = DATA_MNEMONICS.contains(&m)
            || condition_code(m, "cmov").is_some()
            || condition_code(m, "set").is_some();
        let operands_are_plain = self.operands.iter().all(|operand| match operand {
            Operand::Immediate(_) => true,
            Operand::Register(Register::Gpr { index, .. }) => *index != RSP,
            Operand::Memory(_) => m == "lea",
            _ => false,
        });
        !self.is_label()
            && self.prefixes.is_empty()
            && listed
            && operands_are_plain
            && implicit_gprs(self).is_some()
    }

    fn mentions(&self, register: usize) -> bool {
        if self.is_label() {
            return false;
        }
        register == RSP
            || self
                .operands
                .iter()
                .any(|operand| operand_names_gpr(operand, register))
            || match implicit_gprs(self) {
                Some(implicit) => implicit.contains(&register),
                None => true,
            }
    }

    fn overwrites_without_reading(&self, register: usize) -> bool {
        if self.is_label() || register == RSP {
            return false;
        }
        let Some((Operand::Register(Register::Gpr { index, width, high }), sources)) =
            self.operands.split_last()
        else {
            return false;
        };
        if *index != register || *width < 4 || *high {
            return false;
        }
        let implicitly_read =
            implicit_gprs(self).is_none_or(|implicit| implicit.contains(&register));
        if implicitly_read {
            return false;
        }
        let zero_idiom = matches!(self.mnemonic.as_str(), "xor" | "sub")
            && sources.len() == 1
            && sources[0] == *self.operands.last().expect("split_last found it");
        zero_idiom
            || (writes_its_destination_only(self)
                && !sources
                    .iter()
                    .any(|operand| operand_names_gpr(operand, register)))
    }

    fn flag_zero_latch(code: &[Self], branch_pc: usize) -> Option<(&'static str, Operand, i64)> {
        let setter = code.get(branch_pc.checked_sub(1)?)?;
        let increments_by_one = matches!(
            (setter.mnemonic.as_str(), setter.operands.as_slice()),
            ("add", [Operand::Immediate(1), Operand::Register(_)])
        );
        let op = match code.get(branch_pc)?.mnemonic.as_str() {
            "jne" | "jnz" => "!=",
            "je" | "jz" => "==",
            "jg" | "jnle" => "<",
            "jge" | "jnl" => "<=",
            "jl" | "jnge" => ">",
            "jle" | "jng" => ">=",
            "jae" | "jnb" | "jnc" if increments_by_one => "!=",
            "jb" | "jc" | "jnae" if increments_by_one => "==",
            _ => return None,
        };
        let counter = match (setter.mnemonic.as_str(), setter.operands.as_slice()) {
            ("add" | "sub", [Operand::Immediate(_), Operand::Register(counter)])
            | ("inc" | "dec", [Operand::Register(counter)]) => counter,
            _ => return None,
        };
        let Register::Gpr {
            width, high: false, ..
        } = counter
        else {
            return None;
        };
        Some((op, Operand::Register(*counter), *width))
    }
}

impl Machine for X86_64 {
    type Operand = Operand;
    type Instruction = Instruction;
    type Lanes = DwordLaneBounds;

    fn settle_path_checks(&self) -> Result<(), String> {
        crate::computer::PendingPathChecks::settle(&self.pending_path_checks)
    }
    type LoopLanes = DwordLaneBounds;

    const RETURN_REGISTER: usize = crate::x86::instruction_parser::RAX;
    const RESULT_POINTER_REGISTER: usize = crate::x86::instruction_parser::RDI;
    const RESULT_POINTER_TAKES_AN_ARGUMENT: bool = true;
    const CALLEE_SAVED_REGISTERS: &'static [usize] = &[
        crate::x86::instruction_parser::RBX,
        crate::x86::instruction_parser::RBP,
        12,
        13,
        14,
        15,
    ];

    fn new() -> Self {
        X86_64::new()
    }

    fn fresh_bounds(&self) -> &[ast::Bool] {
        &self.fresh_bounds
    }

    fn add_element_range(&mut self, region: &str, range: ElementRange) {
        self.element_ranges
            .entry(region.to_string())
            .or_default()
            .push(range);
    }

    fn element_ranges_of(&self, region: &str) -> Vec<ElementRange> {
        self.element_ranges.get(region).cloned().unwrap_or_default()
    }

    fn retire_element_ranges(&mut self, region: &str) {
        self.element_ranges.remove(region);
    }

    fn add_pointer_elements(&mut self, region: &str, target: &str) {
        X86_64::add_pointer_elements(self, region, target)
    }

    fn execute(
        &mut self,
        pc: usize,
        instruction: &Instruction,
    ) -> Result<ExecuteReturnType<Operand>, String> {
        self.current_line = pc;
        let stack_pointer = self.registers[RSP].clone();
        self.registers[RSP] = self.rebased_stack_pointer(stack_pointer);
        X86_64::execute(self, pc, instruction)
    }

    fn fingerprint(&self, with_flags: bool) -> Option<String> {
        Some(X86_64::fingerprint(self, with_flags))
    }

    fn solver(&self) -> &Solver {
        &self.solver
    }

    fn set_solver(&mut self, solver: Solver) {
        self.solver = EmptiedOnClone::new(solver);
    }

    fn get_state(&self) -> MachineState {
        X86_64::get_state(self)
    }

    fn set_state(&mut self, state: MachineState) {
        X86_64::set_state(self, state)
    }

    fn register_at(&self, index: usize) -> RegisterValue {
        X86_64::register_at(self, index)
    }

    fn set_register_at(&mut self, index: usize, value: RegisterValue) {
        X86_64::set_register_at(self, index, value)
    }

    fn get_register(&mut self, register: &Operand) -> RegisterValue {
        X86_64::get_register(self, register)
    }

    fn set_register(
        &mut self,
        register: &Operand,
        kind: RegisterKind,
        base: Option<AbstractExpression>,
        offset: i64,
    ) {
        X86_64::set_register(self, register, kind, base, offset)
    }

    fn loaded(&self, index: usize) -> bool {
        self.loaded.get(index).copied().unwrap_or(false)
    }

    fn lanes(&self) -> Self::Lanes {
        X86_64::dword_lane_bounds(self)
    }

    fn set_lanes(&mut self, lanes: Self::Lanes) {
        X86_64::set_dword_lane_bounds(self, lanes)
    }

    fn loop_lanes(&self) -> Self::LoopLanes {
        X86_64::dword_lane_bounds(self)
    }

    fn keep_loop_lanes(&mut self, previous: &Self::LoopLanes, current: Self::LoopLanes) {
        X86_64::keep_invariant_dword_lanes(self, previous, current)
    }

    fn set_flags(&mut self, flags: [Option<FlagValue>; 4]) {
        X86_64::set_flags(self, flags)
    }

    fn set_unknown_flags(&mut self) {
        X86_64::set_unknown_flags(self)
    }

    fn fresh_index(&mut self) -> usize {
        self.unknown_counter += 1;
        self.unknown_counter - 1
    }

    fn substitute_symbol(&mut self, symbol: &str, value: &AbstractExpression) {
        X86_64::substitute_symbol(self, symbol, value)
    }

    fn stack_pointer_at_return(&self) -> (RegisterValue, i64) {
        (self.registers[RSP].clone(), RETURN_ADDRESS_BYTES)
    }

    fn read_rw_queue(&self) -> Vec<MemoryAccess> {
        self.rw_queue.clone()
    }

    fn clear_rw_queue(&mut self) {
        self.rw_queue.clear();
    }

    fn memory(&self) -> &BTreeMap<String, MemorySafeRegion> {
        &self.memory
    }

    fn memory_mut(&mut self) -> &mut BTreeMap<String, MemorySafeRegion> {
        &mut self.memory
    }

    fn memory_labels(&self) -> &BTreeMap<String, (String, i64)> {
        &self.memory_labels
    }

    fn code_labels(&self) -> &BTreeSet<String> {
        &self.code_labels
    }

    fn set_code_labels(&mut self, labels: Rc<BTreeSet<String>>) {
        self.code_labels = labels;
    }

    fn add_data_symbol(&mut self, name: &str, section: &str, offset: i64, _size: Option<i64>) {
        if super::EXTERNAL_REGIONS
            .iter()
            .any(|(external, _)| *external == name)
        {
            self.memory.remove(name);
        }
        self.memory_labels
            .insert(name.to_string(), (section.to_string(), offset));
    }

    fn write_journal(&self) -> &[CellWrite] {
        &self.write_journal
    }

    fn write_journal_mut(&mut self) -> &mut Vec<CellWrite> {
        &mut self.write_journal
    }

    fn blind_stack_writes(&self) -> &[(AbstractExpression, i64, i64)] {
        &self.blind_stack_writes
    }

    fn select_definitions(&self) -> &SelectDefinitions {
        &self.select_definitions
    }

    fn select_definitions_mut(&mut self) -> &mut SelectDefinitions {
        &mut self.select_definitions
    }

    fn symbols_bounding_counter(&self) -> &BTreeMap<String, Vec<String>> {
        &self.symbols_bounding_counter
    }

    fn symbols_bounding_counter_mut(&mut self) -> &mut BTreeMap<String, Vec<String>> {
        &mut self.symbols_bounding_counter
    }

    fn element_facts(&self) -> &ElementFacts {
        &self.element_facts
    }

    fn set_immediate(&mut self, register: String, value: u64) {
        X86_64::set_immediate(self, register, value)
    }

    fn set_abstract(&mut self, register: String, value: AbstractExpression) {
        X86_64::set_abstract(self, register, value)
    }

    fn set_argument(&mut self, index: usize, value: AbstractExpression) {
        X86_64::set_argument(self, index, value)
    }
}
