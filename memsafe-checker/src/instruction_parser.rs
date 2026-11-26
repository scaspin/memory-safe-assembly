#[derive(Debug, Clone, PartialEq)]
pub struct Instruction {
    pub ty: InstructionType,
    pub opcode: String,
    pub operands: Vec<Operand>,
}

#[derive(Debug, Clone, PartialEq)]
pub enum Arrangement {
    B8,
    B16,
    H4,
    H8,
    S2,
    S4,
    D2,
    D,
    S,
    H,
    B,
    Q,
}

#[derive(Debug, Clone, PartialEq)]
pub enum RePrefix {
    X,
    W,
    V,
    Fp,
    Sp,
    Ra,
    Ze,
}

impl Arrangement {
    pub fn width(&self) -> i64 {
        match self {
            Arrangement::B16
            | Arrangement::H8
            | Arrangement::S4
            | Arrangement::D2
            | Arrangement::Q => 16,
            Arrangement::B8 | Arrangement::H4 | Arrangement::S2 | Arrangement::D => 8,
            Arrangement::S => 4,
            Arrangement::H => 2,
            Arrangement::B => 1,
        }
    }

    pub fn element_width(&self) -> i64 {
        match self {
            Arrangement::B8 | Arrangement::B16 | Arrangement::B => 1,
            Arrangement::H4 | Arrangement::H8 | Arrangement::H => 2,
            Arrangement::S2 | Arrangement::S4 | Arrangement::S => 4,
            Arrangement::D | Arrangement::D2 => 8,
            Arrangement::Q => 16,
        }
    }

    pub fn from_string(s: &str) -> Arrangement {
        Arrangement::parse(s).unwrap_or_else(|| panic!("Invalid arrangement string {:?}", s))
    }

    pub fn parse(s: &str) -> Option<Arrangement> {
        match s.to_ascii_lowercase().as_str() {
            "8b" => Some(Arrangement::B8),
            "16b" => Some(Arrangement::B16),
            "4h" => Some(Arrangement::H4),
            "8h" => Some(Arrangement::H8),
            "2s" => Some(Arrangement::S2),
            "4s" => Some(Arrangement::S4),
            "2d" => Some(Arrangement::D2),
            "d" | "1d" => Some(Arrangement::D),
            "s" => Some(Arrangement::S),
            "4b" | "2h" => Some(Arrangement::S),
            "h" => Some(Arrangement::H),
            "b" => Some(Arrangement::B),
            "q" | "1q" => Some(Arrangement::Q),
            _ => None,
        }
    }

    pub fn lane_bytes(&self) -> usize {
        match self {
            Arrangement::B8 | Arrangement::B16 | Arrangement::B => 1,
            Arrangement::H4 | Arrangement::H8 | Arrangement::H => 2,
            Arrangement::S2 | Arrangement::S4 | Arrangement::S => 4,
            Arrangement::D2 | Arrangement::D => 8,
            Arrangement::Q => 16,
        }
    }

    pub fn lanes(&self) -> usize {
        match self {
            Arrangement::B16 => 16,
            Arrangement::B8 | Arrangement::H8 => 8,
            Arrangement::H4 | Arrangement::S4 => 4,
            Arrangement::S2 | Arrangement::D2 => 2,
            Arrangement::B | Arrangement::H | Arrangement::S | Arrangement::D | Arrangement::Q => 1,
        }
    }

    pub fn bytes(&self) -> usize {
        self.lane_bytes() * self.lanes()
    }

    pub fn element(&self) -> Arrangement {
        match self {
            Arrangement::B8 | Arrangement::B16 | Arrangement::B => Arrangement::B,
            Arrangement::H4 | Arrangement::H8 | Arrangement::H => Arrangement::H,
            Arrangement::S2 | Arrangement::S4 | Arrangement::S => Arrangement::S,
            Arrangement::D2 | Arrangement::D => Arrangement::D,
            Arrangement::Q => Arrangement::Q,
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub enum Operand {
    Register(RePrefix, usize),
    Immediate(i64),
    Memory(
        RePrefix,
        usize,
        Option<i64>,
        Option<Box<Operand>>,
        Option<bool>,
    ),
    Bitwise(String, i64),
    ShiftedRegister(Box<Operand>, String, i64),
    VectorRegister(RePrefix, usize),
    Vector(RePrefix, usize, Arrangement),
    VectorAccess(RePrefix, usize, Arrangement, i64),
    Label(String),
    Address(String, i64),
    Other,
}
pub const SCALED_BY_VECTOR_LENGTH: &str = "mul vl";

pub fn register_to_tuple(r: &Operand) -> (RePrefix, usize) {
    match r.clone() {
        Operand::Register(prefix, index) => (prefix, index),
        Operand::VectorRegister(prefix, index) => (prefix, index),
        Operand::Memory(prefix, index, _, _, _) => (prefix, index),
        _ => panic!("Expected a register or vector register operand"),
    }
}

pub fn operand_from_string(a: String) -> Operand {
    if a.starts_with("x")
        || a.starts_with("z")
        || a.starts_with("w")
        || a.starts_with("fp")
        || a.starts_with("sp")
    {
        match a.as_str() {
            "sp" => return Operand::Register(RePrefix::Sp, 0),
            "fp" => return Operand::Register(RePrefix::Fp, 0),
            "ra" => return Operand::Register(RePrefix::Ra, 0),
            "xzr" | "wzr" | "ze" => return Operand::Register(RePrefix::Ze, 0),
            _ => {
                let parts = a.split_at(1);
                let prefix = parts.0;
                if let Ok(num) = parts.1.parse::<usize>() {
                    return match prefix {
                        "x" => Operand::Register(RePrefix::X, num),
                        "w" => Operand::Register(RePrefix::W, num),
                        "z" => Operand::Label(a),
                        _ => panic!("Unknown register prefix: {}", prefix),
                    };
                }
            }
        }
    }

    if let Some(relocation) = a.strip_prefix("#").filter(|rest| rest.starts_with(':')) {
        return operand_from_string(relocation.to_string());
    }
    if a.starts_with("#") {
        if let Ok(n) = a.trim_start_matches("#").parse::<i64>() {
            return Operand::Immediate(n);
        } else {
            return Operand::Immediate(string_to_int(&a));
        }
    }

    if let Some(hex) = a.strip_prefix("0x")
        && let Ok(n) = u64::from_str_radix(hex, 16)
    {
        return Operand::Immediate(n as i64);
    }

    if let Ok(n) = a.parse::<i64>() {
        return Operand::Immediate(n);
    }

    if a.contains('@') {
        return Operand::Address(a, 0);
    }

    if a.contains("#") & !a.contains("[") {
        let mut parts = a.split('#').peekable();
        if !parts
            .peek()
            .expect("need some strings in shift parsing")
            .is_empty()
        {
            return Operand::Bitwise(
                parts
                    .next()
                    .expect("need part before # in shift parsing")
                    .to_string(),
                parts
                    .next()
                    .and_then(|s| constant_expression(s.trim()))
                    .expect("need part after # in shift parsing"),
            );
        }
    }

    if a == "uxtw" || a == "uxtb" || a == "uxth" {
        return Operand::Bitwise(a, 0);
    }

    if a.starts_with("v") {
        if a.contains(".") {
            let mut parts = a.split('.');
            let base = parts
                .next()
                .expect("require base register for simd register");
            let arrangement = parts.next().expect("require a valid simd arrangement");
            if arrangement.contains("[") {
                let mut parts = arrangement.split(&['[', ']']);
                let a = Arrangement::from_string(
                    parts
                        .next()
                        .expect("size indication required for index into vector"),
                );
                let index = string_to_int(parts.next().expect("index required"));

                let parts = base.split_at(1);
                let i = parts
                    .1
                    .parse::<usize>()
                    .expect("vector access number must be a number");
                return Operand::VectorAccess(RePrefix::V, i, a, index);
            } else {
                let a = Arrangement::from_string(arrangement);
                let parts = base.split_at(1);
                let i = parts
                    .1
                    .parse::<usize>()
                    .expect("vector number must be a number");
                return Operand::Vector(RePrefix::V, i, a);
            }
        } else if a.contains("[") && a.contains("]") {
            let mut parts = a.split('[');
            let base = parts
                .next()
                .expect("require base register for simd register");
            let index = string_to_int(parts.next().expect("index required").trim_matches(']'));

            let parts = base.split_at(1);
            let i = parts
                .1
                .parse::<usize>()
                .expect("vector access number must be a number");
            return Operand::VectorAccess(RePrefix::V, i, Arrangement::S, index);
        }
        let parts = a.split_at(1);
        if let Ok(value) = parts.1.parse::<usize>() {
            return Operand::VectorRegister(RePrefix::V, value);
        }
    }

    if a.starts_with("Q") || a.starts_with("q") {
        let parts = a.split_at(1);
        if let Ok(value) = parts.1.parse::<usize>() {
            return Operand::VectorRegister(RePrefix::V, value);
        }
    }

    if a.starts_with("D")
        || a.starts_with("S")
        || a.starts_with("H")
        || a.starts_with("B")
        || a.starts_with("d")
        || a.starts_with("s")
        || a.starts_with("h")
        || a.starts_with("b")
    {
        let parts = a.split_at(1);
        let arr: Arrangement = match parts.0 {
            "B" | "b" => Arrangement::B,
            "S" | "s" => Arrangement::S,
            "D" | "d" => Arrangement::D,
            "H" | "h" => Arrangement::H,
            a => panic!("invalid arrangement {}", a),
        };

        if let Ok(value) = parts.1.parse::<usize>() {
            return Operand::Vector(RePrefix::V, value, arr);
        }
    }

    if a.trim_start_matches('[').starts_with('z') {
        return Operand::Label(a);
    }

    if a.contains("[") || a.contains("]") {
        let mut parts = a.split(',').peekable();
        let mut base: String = String::new();
        let mut offset: Option<i64> = None;
        let mut register_offset: Option<Box<Operand>> = None;
        let mut indexing: Option<bool> = None;

        if let Some(b) = parts.next() {
            if b.contains("]") && parts.peek().is_some() {
                indexing = Some(true);
            }
            base = b.trim_matches(['[', ']', ',']).to_string();
        }

        if let Some(o) = parts.next() {
            let o = o.trim();
            if o.starts_with("x") || o.starts_with("w") {
                let register = operand_from_string(o.trim_matches([']', '!']).to_string());
                register_offset = Some(Box::new(match parts.next() {
                    Some(extend) => {
                        let mut pieces = extend.trim_matches([']', '!']).split('#');
                        let op = pieces.next().unwrap_or("").to_string();
                        let amount = pieces.next().map(string_to_int).unwrap_or(0);
                        Operand::ShiftedRegister(Box::new(register), op, amount)
                    }
                    None => register,
                }));
            } else if o.trim_start_matches('#').starts_with(":lo12:") {
                offset = Some(0);
                if let Some(unparsed) = parts.next() {
                    panic!("memory operand {a} has an unparsed tail {unparsed}");
                }
            } else {
                offset = Some(string_to_int(o.trim_matches(['[', ']', ',', '#', '!'])));
                if let Some(unparsed) = parts.next() {
                    let scaled = parts.next().map(|rest| rest.trim_matches([']', ' ']));
                    if unparsed.trim() != "mul" || scaled != Some("vl") {
                        panic!("memory operand {a} has an unparsed tail {unparsed}");
                    }
                    register_offset = Some(Box::new(Operand::Label(
                        SCALED_BY_VECTOR_LENGTH.to_string(),
                    )));
                }
            }
        }

        if a.contains("!") {
            indexing = Some(false);
        }

        let mut num = 0;

        let prefix = {
            match base.as_str() {
                "sp" => RePrefix::Sp,
                "fp" => RePrefix::Fp,
                "ra" => RePrefix::Ra,
                "xzr" | "wzr" | "ze" => RePrefix::Ze,
                _ => {
                    let reg = base.split_at(1);
                    if let Ok(n) = reg.1.parse::<usize>() {
                        num = n;
                    }
                    match reg.0 {
                        "x" => RePrefix::X,
                        "w" => RePrefix::W,
                        _ => panic!("Unknown register prefix: {}", reg.0),
                    }
                }
            }
        };

        return Operand::Memory(prefix, num, offset, register_offset, indexing);
    }

    if !a.is_empty() {
        let stripped = a.trim_matches(|c| c == ':');
        return Operand::Label(stripped.to_string());
    }

    Operand::Other
}

fn combine_shifted_operands(parts: Vec<String>) -> Vec<String> {
    let mut result: Vec<String> = Vec::new();
    let mut parts = parts.into_iter().peekable();

    while let Some(part) = parts.next() {
        let shift = matches!(
            part.as_str(),
            "lsl"
                | "lsr"
                | "asr"
                | "ror"
                | "uxtb"
                | "uxth"
                | "uxtw"
                | "uxtx"
                | "sxtb"
                | "sxth"
                | "sxtw"
                | "sxtx"
        );
        if shift
            && let Some(amount) = parts.peek()
            && amount.starts_with('#')
        {
            let amount = parts.next().expect("peeked");
            result.push(format!("{part}{amount}"));
            continue;
        }
        result.push(part);
    }

    result
}

const SHIFT_MNEMONICS: [&str; 13] = [
    "lsl", "lsr", "asr", "ror", "msl", "uxtw", "uxtb", "uxth", "uxtx", "sxtw", "sxth", "sxtb",
    "sxtx",
];

fn combine_shift_operands(parts: Vec<String>) -> Vec<String> {
    let mut result: Vec<String> = Vec::new();
    let mut i = 0;
    while i < parts.len() {
        let is_shift = SHIFT_MNEMONICS.contains(&parts[i].to_lowercase().as_str());
        let is_extend = {
            let p = parts[i].to_lowercase();
            p.starts_with("uxt") || p.starts_with("sxt")
        };
        if is_shift && i + 1 < parts.len() && parts[i + 1].starts_with('#') {
            result.push(format!("{}{}", parts[i], parts[i + 1]));
            i += 2;
        } else if is_shift && is_extend && i > 0 {
            result.push(format!("{}#0", parts[i]));
            i += 1;
        } else {
            result.push(parts[i].clone());
            i += 1;
        }
    }
    result
}

fn combine_addressing_modes_operands(parts: Vec<String>) -> Vec<String> {
    let parts = combine_shift_operands(parts);
    let mut result = Vec::new();

    let mut last_instance = parts.len() + 1;
    for (i, part) in parts.iter().enumerate().skip(1) {
        if part.contains("[") {
            last_instance = i;
        }
    }

    for j in 0..parts.len() {
        if j == last_instance {
            let rest = parts[j..].join(",");
            result.push(rest);
            break;
        } else {
            result.push(parts[j].clone());
        }
    }

    result
}

#[derive(Debug, Clone, PartialEq)]
pub enum InstructionType {
    Arithmetic,
    Memory,
    ControlFlow,
    SIMDArithmetic,
    SIMDManagement,
    Label,
    Def,
    Other,
}

fn normalize_arrangement_suffix(opcode: &mut String, operands: &mut [Operand]) {
    if opcode.starts_with('.') {
        return;
    }
    let Some((base, suffix)) = opcode.rsplit_once('.') else {
        return;
    };
    let Some(arrangement) = Arrangement::parse(suffix) else {
        return;
    };

    *opcode = base.to_string();
    for operand in operands.iter_mut() {
        match operand {
            Operand::VectorRegister(prefix, num) => {
                *operand = Operand::Vector(prefix.clone(), *num, arrangement.clone());
            }
            Operand::VectorAccess(_, _, element, _) => {
                *element = arrangement.element();
            }
            _ => (),
        }
    }
}

fn match_instruction_type(opcode: &str, operands: &[Operand]) -> InstructionType {
    if matches!(opcode, "brk" | "udf" | "hlt") {
        return InstructionType::Other;
    }
    if operands.is_empty() {
        if opcode.ends_with(':') {
            return InstructionType::Label;
        }
        return InstructionType::Other;
    } else if opcode.starts_with('.') || opcode.starts_with('#') {
        return InstructionType::Def;
    } else if matches!(
        opcode,
        "ldr" | "ldp" | "str" | "stp" | "ldur" | "ldurb" | "ldurh" | "stur" | "sturb" | "sturh"
    ) && operands.iter().any(|op| matches!(op, Operand::Memory(..)))
    {
        return InstructionType::Memory;
    } else if operands
        .iter()
        .any(|op| matches!(op, Operand::VectorAccess(..)))
        || ((operands.iter().any(|op| matches!(op, Operand::Vector(..)))
            || operands
                .iter()
                .any(|op| matches!(op, Operand::VectorRegister(..))))
            && (operands
                .iter()
                .any(|op| matches!(op, Operand::Register(..)))
                || operands.iter().any(|op| matches!(op, Operand::Memory(..)))))
    {
        return InstructionType::SIMDManagement;
    } else if operands.iter().any(|op| matches!(op, Operand::Memory(..))) {
        return InstructionType::Memory;
    } else if operands.iter().any(|op| matches!(op, Operand::Address(..))) {
        return InstructionType::ControlFlow;
    } else if !matches!(opcode, "mov" | "movz" | "movk")
        && (operands.len() > 2 || opcode == "clz")
        && operands.iter().all(|op| {
            matches!(op, Operand::Register(..))
                || matches!(op, Operand::Immediate(_))
                || matches!(op, Operand::Bitwise(..))
        })
    {
        return InstructionType::Arithmetic;
    } else if operands
        .iter()
        .any(|op| matches!(op, Operand::Vector(..)) || matches!(op, Operand::VectorRegister(..)))
    {
        return InstructionType::SIMDArithmetic;
    } else if opcode.starts_with("b")
        || opcode.starts_with("j")
        || opcode.contains("adr")
        || opcode.starts_with("adrp")
        || operands.iter().any(|op| matches!(op, Operand::Label(..)))
    {
        return InstructionType::ControlFlow;
    }
    InstructionType::Other
}

const CONDITION_CODES: [&str; 16] = [
    "eq", "ne", "cs", "hs", "cc", "lo", "mi", "pl", "vs", "vc", "hi", "ls", "ge", "lt", "gt", "le",
];

fn split_operands(input: &str) -> Vec<String> {
    let mut parts = Vec::new();
    let mut current = String::new();
    let mut depth = 0usize;
    for (at, c) in input.char_indices() {
        let continues_immediate = (c == ' ' || c == '\t')
            && current.contains('#')
            && (current.ends_with(['+', '-', '*'])
                || input[at..].trim_start().starts_with(['+', '-', '*']));
        if continues_immediate {
            continue;
        }
        match c {
            '(' => {
                depth += 1;
                current.push(c);
            }
            ')' => {
                depth = depth.saturating_sub(1);
                current.push(c);
            }
            ',' | ' ' | '\t' if depth == 0 => {
                if !current.is_empty() {
                    parts.push(std::mem::take(&mut current));
                }
            }
            _ => current.push(c),
        }
    }
    if !current.is_empty() {
        parts.push(current);
    }
    parts
}

fn split_vector_name(name: &str) -> (char, usize, String) {
    let (register, arrangement) = name
        .split_once('.')
        .expect("vector range endpoint needs an arrangement");
    let bank = match register.chars().next() {
        Some('z' | 'Z') => 'z',
        _ => 'v',
    };
    let number = register[1..]
        .parse::<usize>()
        .expect("vector range endpoint needs a register number");
    (bank, number, arrangement.to_string())
}

fn expand_vector_ranges(input: &str) -> String {
    let Some(open) = input.find('{') else {
        return input.to_string();
    };
    let Some(close) = input[open..].find('}').map(|i| i + open) else {
        return input.to_string();
    };
    let group = &input[open + 1..close];
    if !group.contains('-') {
        return input.to_string();
    }

    let mut ends = group.split('-');
    let first = ends.next().expect("vector range start").trim();
    let last = ends.next().expect("vector range end").trim();
    let (bank, first_num, arrangement) = split_vector_name(first);
    let (_, last_num, _) = split_vector_name(last);

    let count = if last_num >= first_num {
        last_num - first_num
    } else {
        last_num + 32 - first_num
    };
    let expanded = (0..=count)
        .map(|i| format!("{bank}{}.{}", (first_num + i) % 32, arrangement))
        .collect::<Vec<_>>()
        .join(", ");

    format!("{}{{{}}}{}", &input[..open], expanded, &input[close + 1..])
}

impl Instruction {
    pub fn new(input: String) -> Self {
        let input = expand_vector_ranges(&input);
        let delete_curly_brackets = input
            .split(';')
            .next()
            .unwrap_or("")
            .replace(" }", "")
            .replace("} ", "")
            .replace("{", " ")
            .replace("\t", " ")
            .replace("}", "");
        let mut parts = split_operands(&delete_curly_brackets).into_iter();
        let mut opcode = parts
            .next()
            .expect("Require opcode for instruction")
            .to_string();
        if let Some(condition) = opcode.strip_prefix('b')
            && CONDITION_CODES.contains(&condition)
        {
            opcode = format!("b.{condition}");
        }

        let combine_brackets = combine_addressing_modes_operands(combine_shifted_operands(
            parts.map(|s| s.to_string()).collect(),
        ));

        let mut operands: Vec<Operand> = combine_brackets
            .into_iter()
            .map(|s| operand_from_string(s.to_string()))
            .collect();

        normalize_arrangement_suffix(&mut opcode, &mut operands);

        let ty = match_instruction_type(&opcode, &operands);

        if ty == InstructionType::Label {
            opcode = opcode.trim_matches(|c| c == ':').to_string();
        }

        Instruction {
            ty,
            opcode,
            operands,
        }
    }

    pub fn is_simd(&self) -> bool {
        self.operands.iter().any(|op| {
            matches!(
                op,
                Operand::VectorRegister(..) | Operand::Vector(..) | Operand::VectorAccess(..)
            )
        })
    }

    pub fn is_label(&self) -> bool {
        self.ty == InstructionType::Label
    }
}

struct ConstantExpression<'a> {
    rest: &'a str,
}

impl ConstantExpression<'_> {
    fn eat(&mut self, token: &str) -> bool {
        self.rest = self.rest.trim_start();
        match self.rest.strip_prefix(token) {
            Some(after) => {
                self.rest = after;
                true
            }
            None => false,
        }
    }

    fn sum(&mut self) -> Option<i64> {
        let mut value = self.product()?;
        loop {
            if self.eat("+") {
                value = value.wrapping_add(self.product()?);
            } else if self.eat("-") {
                value = value.wrapping_sub(self.product()?);
            } else {
                return Some(value);
            }
        }
    }

    fn product(&mut self) -> Option<i64> {
        let mut value = self.unary()?;
        loop {
            if self.eat("*") {
                value = value.wrapping_mul(self.unary()?);
            } else if self.eat("/") {
                value = value.checked_div(self.unary()?)?;
            } else if self.eat("<<") {
                value = value.checked_shl(u32::try_from(self.unary()?).ok()?)?;
            } else if self.eat(">>") {
                value = value.checked_shr(u32::try_from(self.unary()?).ok()?)?;
            } else {
                return Some(value);
            }
        }
    }

    fn unary(&mut self) -> Option<i64> {
        if self.eat("-") {
            return self.unary().map(i64::wrapping_neg);
        }
        if self.eat("~") {
            return self.unary().map(|v| !v);
        }
        if self.eat("(") {
            let value = self.sum()?;
            return self.eat(")").then_some(value);
        }
        self.rest = self.rest.trim_start();
        let (digits, radix) = match self.rest.strip_prefix("0x") {
            Some(hex) => (hex, 16),
            None => (self.rest, 10),
        };
        let end = digits
            .find(|c: char| !c.is_digit(radix))
            .unwrap_or(digits.len());
        if end == 0 {
            return None;
        }
        let value = u64::from_str_radix(&digits[..end], radix).ok()? as i64;
        self.rest = &digits[end..];
        Some(value)
    }
}

fn constant_expression(s: &str) -> Option<i64> {
    let mut parser = ConstantExpression { rest: s };
    let value = parser.sum()?;
    parser.rest.trim().is_empty().then_some(value)
}

const VECTOR_ONLY_ENCODINGS: [(u32, u32, &str); 27] = [
    (0xffe0_8000, 0xce00_0000, "eor3"),
    (0xffe0_8000, 0xce20_0000, "bcax"),
    (0xffe0_fc00, 0xce60_8000, "sha512h"),
    (0xffe0_fc00, 0xce60_8400, "sha512h2"),
    (0xffe0_fc00, 0xce60_8800, "sha512su1"),
    (0xffe0_fc00, 0xce60_8c00, "rax1"),
    (0xffff_fc00, 0xcec0_8000, "sha512su0"),
    (0xffe0_0000, 0xce80_0000, "xar"),
    (0xffe0_fc00, 0x5e00_0000, "sha1c"),
    (0xffe0_fc00, 0x5e00_1000, "sha1p"),
    (0xffe0_fc00, 0x5e00_2000, "sha1m"),
    (0xffe0_fc00, 0x5e00_3000, "sha1su0"),
    (0xffe0_fc00, 0x5e00_4000, "sha256h"),
    (0xffe0_fc00, 0x5e00_5000, "sha256h2"),
    (0xffe0_fc00, 0x5e00_6000, "sha256su1"),
    (0xffff_fc00, 0x5e28_0800, "sha1h"),
    (0xffff_fc00, 0x5e28_1800, "sha1su1"),
    (0xffff_fc00, 0x5e28_2800, "sha256su0"),
    (0xffe0_8000, 0xce40_0000, "sm3ss1"),
    (0xffe0_cc00, 0xce40_8000, "sm3tt1a"),
    (0xffe0_cc00, 0xce40_8400, "sm3tt1b"),
    (0xffe0_cc00, 0xce40_8800, "sm3tt2a"),
    (0xffe0_cc00, 0xce40_8c00, "sm3tt2b"),
    (0xffe0_fc00, 0xce60_c000, "sm3partw1"),
    (0xffe0_fc00, 0xce60_c400, "sm3partw2"),
    (0xffe0_fc00, 0xce60_c800, "sm4ekey"),
    (0xffff_fc00, 0xcec0_8400, "sm4e"),
];

const POINTER_AUTHENTICATION_AND_BRANCH_TARGET_HINTS: [u32; 8] = [
    0xd503233f, 0xd50323bf, 0xd503237f, 0xd50323ff, 0xd503241f, 0xd503245f, 0xd503249f, 0xd50324df,
];

pub fn decode_vector_only_word(word: u32) -> Option<String> {
    if POINTER_AUTHENTICATION_AND_BRANCH_TARGET_HINTS.contains(&word) {
        return Some("hint".to_string());
    }
    let (_, _, opcode) = VECTOR_ONLY_ENCODINGS
        .iter()
        .find(|(mask, value, _)| word & mask == *value)?;
    let field = |shift: u32| (word >> shift) & 31;
    let vector = |shift: u32| format!("v{}.16b", field(shift));
    let operands = match *opcode {
        "eor3" | "bcax" | "sm3ss1" => vec![vector(0), vector(5), vector(16), vector(10)],
        "xar" => vec![
            vector(0),
            vector(5),
            vector(16),
            format!("#{}", (word >> 10) & 63),
        ],
        "sha512su0" | "sha1h" | "sha1su1" | "sha256su0" | "sm4e" => vec![vector(0), vector(5)],
        _ => vec![vector(0), vector(5), vector(16)],
    };
    Some(format!("{opcode} {}", operands.join(", ")))
}

pub fn string_to_int(s: &str) -> i64 {
    let value: i64;
    let v = s.trim().trim_start_matches('#').trim();
    if let Some(value) = constant_expression(v) {
        return value;
    }
    if let Some(rest) = v.strip_prefix('~') {
        return !string_to_int(rest);
    }
    if let Some(inner) = v.strip_prefix('(').and_then(|i| i.strip_suffix(')')) {
        return string_to_int(inner);
    }
    if let Some((base, shift)) = v.split_once("<<") {
        value = string_to_int(base) << string_to_int(shift);
    } else if v.contains('*') {
        value = v.split('*').map(string_to_int).product();
    } else if v.contains('+') {
        value = v.split('+').map(string_to_int).sum();
    } else if v.starts_with("0x") {
        value = i128::from_str_radix(
            v.strip_prefix("0x").expect("radix parse strip 0x failed"),
            16,
        )
        .expect("radix parse failed") as i64;
    } else if v.starts_with("-0x") {
        value = -i128::from_str_radix(
            v.strip_prefix("-0x").expect("radix parse strip -0x failed"),
            16,
        )
        .expect("radix parse negative failed") as i64;
    } else {
        let clean = &v.replace(
            &['(', ')', ',', '\"', '.', ';', ':', '\'', '#', '[', ']'][..],
            "",
        );
        value = clean
            .parse::<i64>()
            .unwrap_or_else(|_| panic!("integer parsing failed {:?}", clean));
    }

    value
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn immediates_evaluate_with_assembler_precedence() {
        assert_eq!(string_to_int("#64*4-16"), 240);
        assert_eq!(string_to_int("#32*(12-4)"), 256);
        assert_eq!(string_to_int("#8*(10+2)"), 96);
        assert_eq!(string_to_int("#2+3*4"), 14);
        assert_eq!(string_to_int("#-8*8"), -64);
        assert_eq!(string_to_int("#1<<12"), 4096);
        assert_eq!(string_to_int("#0x10+1"), 17);
        assert_eq!(string_to_int("#~0"), -1);
    }

    #[test]
    fn a_shifted_register_index_keeps_its_shift() {
        let instruction = Instruction::new("ldr q24, [x3, x12, lsl #4]".to_string());
        let Operand::Memory(_, 3, None, Some(index), None) = &instruction.operands[1] else {
            panic!("{:?}", instruction.operands[1]);
        };
        assert_eq!(
            **index,
            Operand::ShiftedRegister(
                Box::new(Operand::Register(RePrefix::X, 12)),
                "lsl".to_string(),
                4
            )
        );
    }

    #[test]
    fn mrs_reads_a_system_register_into_a_general_one() {
        let instruction = Instruction::new("mrs x2, s3_3_c2_c4_0".to_string());
        assert_eq!(instruction.opcode, "mrs");
        assert_eq!(instruction.operands[0], Operand::Register(RePrefix::X, 2));
    }

    #[test]
    fn test_parse_add_register() {
        let good_result = Instruction {
            ty: InstructionType::Arithmetic,
            opcode: String::from("add"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 0),
                Operand::Register(RePrefix::X, 0),
                Operand::Register(RePrefix::X, 1),
            ]),
        };

        assert_eq!(Instruction::new("add x0,x0,x1".to_string()), good_result,);
        assert_eq!(
            Instruction::new("add x0 , x0 , x1".to_string()),
            good_result,
        );
        assert_eq!(
            Instruction::new(" add x0 , x0 , x1".to_string()),
            good_result,
        );
    }

    #[test]
    fn test_parse_add_immediate() {
        let good_result = Instruction {
            ty: InstructionType::Arithmetic,
            opcode: String::from("add"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 0),
                Operand::Register(RePrefix::X, 0),
                Operand::Immediate(4),
            ]),
        };

        assert_eq!(Instruction::new("add x0,x0,#4".to_string()), good_result);
    }

    #[test]
    fn test_parse_add_shifted_immediate() {
        let good_result = Instruction {
            ty: InstructionType::Arithmetic,
            opcode: String::from("add"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 0),
                Operand::Register(RePrefix::X, 0),
                Operand::Immediate(2),
                Operand::Bitwise(String::from("lsl"), 12),
            ]),
        };

        assert_eq!(
            Instruction::new("add x0,x0,#2,lsl#12".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_rev_single_src() {
        let good_result = Instruction {
            ty: InstructionType::Other,
            opcode: String::from("rev"),
            operands: Vec::from([
                Operand::Register(RePrefix::W, 3),
                Operand::Register(RePrefix::W, 3),
            ]),
        };

        assert_eq!(Instruction::new("rev w3,w3".to_string()), good_result);
    }

    #[test]
    fn test_parse_add_address() {
        let good_result = Instruction {
            ty: InstructionType::ControlFlow,
            opcode: String::from("add"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 30),
                Operand::Register(RePrefix::X, 30),
                Operand::Address(String::from("LK256@PAGEOFF"), 0),
            ]),
        };
        assert_eq!(
            Instruction::new("add	x30,x30,LK256@PAGEOFF".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_str() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("str"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 0),
                Operand::Memory(RePrefix::X, 29, None, None, None),
            ]),
        };
        assert_eq!(Instruction::new("str x0,[x29]".to_string()), good_result);
    }

    #[test]
    fn test_parse_str_immediate() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("str"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 0),
                Operand::Memory(RePrefix::X, 29, Some(112), None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("str x0,[x29,#112]".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_stp_register_address() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("stp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 20),
                Operand::Register(RePrefix::X, 21),
                Operand::Memory(RePrefix::X, 0, None, None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("stp x20,x21,[x0]".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_stp_signed_offset() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("stp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 22),
                Operand::Register(RePrefix::X, 23),
                Operand::Memory(RePrefix::X, 0, Some(8), None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("stp x22,x23,[x0,#8]".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_stp_signed_offset_arithmetic() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("stp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 22),
                Operand::Register(RePrefix::X, 23),
                Operand::Memory(RePrefix::X, 0, Some(8), None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("stp x22,x23,[x0,#2*4]".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_stp_post_index() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("stp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 22),
                Operand::Register(RePrefix::X, 23),
                Operand::Memory(RePrefix::X, 0, Some(8), None, Some(true)),
            ]),
        };
        assert_eq!(
            Instruction::new("stp x22,x23,[x0],#8".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_stp_post_index_arithmetic() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("stp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 22),
                Operand::Register(RePrefix::X, 23),
                Operand::Memory(RePrefix::X, 0, Some(8), None, Some(true)),
            ]),
        };
        assert_eq!(
            Instruction::new("stp x22,x23,[x0],#2*4".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_stp_pre_index() {
        let good_result = Instruction {
            opcode: String::from("stp"),
            ty: InstructionType::Memory,
            operands: Vec::from([
                Operand::Register(RePrefix::X, 29),
                Operand::Register(RePrefix::X, 30),
                Operand::Memory(RePrefix::X, 0, Some(-128), None, Some(false)),
            ]),
        };
        assert_eq!(
            Instruction::new("stp x29,x30,[x0,#-128]!".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_cmp_register_immediate() {
        let good_result = Instruction {
            ty: InstructionType::Other,
            opcode: String::from("cmp"),
            operands: Vec::from([Operand::Register(RePrefix::X, 0), Operand::Immediate(2)]),
        };
        assert_eq!(Instruction::new("cmp x0,#2".to_string()), good_result);
    }

    #[test]
    fn test_parse_cmp_register() {
        let good_result = Instruction {
            ty: InstructionType::Other,
            opcode: String::from("cmp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 0),
                Operand::Register(RePrefix::X, 1),
            ]),
        };
        assert_eq!(Instruction::new("cmp x0,x1".to_string()), good_result);
    }

    #[test]
    fn test_parse_cmp_shifted_register() {
        let good_result = Instruction {
            ty: InstructionType::Arithmetic,
            opcode: String::from("cmp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 0),
                Operand::Register(RePrefix::X, 1),
                Operand::Bitwise(String::from("lsr"), 2),
            ]),
        };
        assert_eq!(Instruction::new("cmp x0,x1,lsr#2".to_string()), good_result);
    }

    #[test]
    fn test_parse_adrp() {
        let good_result = Instruction {
            ty: InstructionType::ControlFlow,
            opcode: String::from("adrp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 30),
                Operand::Address(String::from("LK256@PAGE"), 0),
            ]),
        };
        assert_eq!(
            Instruction::new("adrp x30,LK256@PAGE".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_adrp_from_sha256() {
        let good_result = Instruction {
            ty: InstructionType::ControlFlow,
            opcode: String::from("adrp"),
            operands: Vec::from([
                Operand::Register(RePrefix::X, 9),
                Operand::Address(String::from("_BORINGSSL_function_hit@PAGEE"), 0),
            ]),
        };
        assert_eq!(
            Instruction::new("adrp	x9,_BORINGSSL_function_hit@PAGEE".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_b_condition_bne() {
        let good_result = Instruction {
            ty: InstructionType::ControlFlow,
            opcode: String::from("b.ne"),
            operands: Vec::from([Operand::Label(String::from("Loop"))]),
        };
        assert_eq!(Instruction::new("b.ne Loop".to_string()), good_result);
    }

    #[test]
    fn test_parse_b() {
        let good_result = Instruction {
            ty: InstructionType::ControlFlow,
            opcode: String::from("b"),
            operands: Vec::from([Operand::Label(String::from("Loop"))]),
        };
        assert_eq!(Instruction::new("b Loop".to_string()), good_result);
    }

    #[test]
    fn test_parse_cbnz() {
        let good_result = Instruction {
            ty: InstructionType::ControlFlow,
            opcode: String::from("cbnz"),
            operands: Vec::from([
                Operand::Register(RePrefix::W, 19),
                Operand::Label(String::from("Loop_16_xx")),
            ]),
        };
        assert_eq!(
            Instruction::new("cbnz w19,Loop_16_xx".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_spaced_shift_matches_unspaced() {
        assert_eq!(
            Instruction::new("add x19, x8, x17, lsl #4".to_string()),
            Instruction::new("add x19,x8,x17,lsl#4".to_string())
        );
        assert_eq!(
            Instruction::new("and w11, w19, w22, asr #31".to_string()),
            Instruction::new("and w11,w19,w22,asr#31".to_string())
        );
        assert_eq!(
            Instruction::new("add x4, x0, x1, lsr #3".to_string()),
            Instruction::new("add x4,x0,x1,lsr#3".to_string())
        );
    }

    #[test]
    fn test_parse_ret() {
        let good_result = Instruction {
            ty: InstructionType::Other,
            opcode: String::from("ret"),
            operands: Vec::new(),
        };
        assert_eq!(Instruction::new("ret".to_string()), good_result);
    }

    #[test]
    fn test_parse_ret_register() {
        let good_result = Instruction {
            ty: InstructionType::Other,
            opcode: String::from("ret"),
            operands: vec![Operand::Register(RePrefix::X, 15)],
        };
        assert_eq!(Instruction::new("ret x15".to_string()), good_result);
    }

    #[test]
    fn test_parse_ignores_objdump_comment() {
        let good_result = Instruction {
            ty: InstructionType::Arithmetic,
            opcode: String::from("sub"),
            operands: vec![
                Operand::Register(RePrefix::Sp, 0),
                Operand::Register(RePrefix::Sp, 0),
                Operand::Immediate(1),
                Operand::Bitwise("lsl".to_string(), 12),
            ],
        };
        assert_eq!(
            Instruction::new("sub\tsp, sp, #1, lsl #12          ; =0x1000".to_string()),
            good_result
        );
        assert_eq!(
            Instruction::new("mov\tw15, #0x40              ; =64".to_string()).operands,
            vec![Operand::Register(RePrefix::W, 15), Operand::Immediate(64)]
        );
    }

    #[test]
    fn test_parse_extended_register_offset() {
        let shifted = |amount| {
            Operand::Memory(
                RePrefix::X,
                2,
                None,
                Some(Box::new(Operand::ShiftedRegister(
                    Box::new(Operand::Register(RePrefix::W, 8)),
                    "uxtw".to_string(),
                    amount,
                ))),
                None,
            )
        };
        assert_eq!(
            Instruction::new("ldr q0, [x2, w8, uxtw #1]".to_string()).operands[1],
            shifted(1)
        );
        assert_eq!(
            Instruction::new("ldr d0, [x2, w8, uxtw]".to_string()).operands[1],
            shifted(0)
        );
        assert_eq!(
            Instruction::new("ldr x0, [x2, x8]".to_string()).operands[1],
            Operand::Memory(
                RePrefix::X,
                2,
                None,
                Some(Box::new(Operand::Register(RePrefix::X, 8))),
                None
            )
        );
    }

    #[test]
    fn test_parse_simd_ld1() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("ld1"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 0, Arrangement::B16),
                Operand::Memory(RePrefix::X, 16, None, None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("ld1 { v0.16b }, [x16]".to_string()),
            good_result
        );
    }
    #[test]
    fn test_parse_simd_ld1_multiple_dst() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("ld1"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 24, Arrangement::D2),
                Operand::Vector(RePrefix::V, 25, Arrangement::D2),
                Operand::Vector(RePrefix::V, 26, Arrangement::D2),
                Operand::Vector(RePrefix::V, 27, Arrangement::D2),
                Operand::Memory(RePrefix::X, 10, None, None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("ld1 {v24.2d,v25.2d,v26.2d,v27.2d}, [x10]".to_string()),
            good_result
        );
    }
    #[test]
    fn test_parse_simd_ld1_multiple_dst_with_offset() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("ld1"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 20, Arrangement::D2),
                Operand::Vector(RePrefix::V, 21, Arrangement::D2),
                Operand::Vector(RePrefix::V, 22, Arrangement::D2),
                Operand::Vector(RePrefix::V, 23, Arrangement::D2),
                Operand::Memory(RePrefix::X, 10, Some(64), None, Some(true)),
            ]),
        };
        assert_eq!(
            Instruction::new("ld1	{v20.2d,v21.2d,v22.2d,v23.2d}, [x10],#64".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_st1() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("st1"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 5, Arrangement::H8),
                Operand::Memory(RePrefix::X, 0, None, None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("st1 { v5.8h }, [x0]".to_string()),
            good_result
        );
    }
    #[test]
    fn test_parse_simd_st1_register_offset() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("st1"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 0, Arrangement::S4),
                Operand::Memory(
                    RePrefix::X,
                    0,
                    None,
                    Some(Box::new(Operand::Register(RePrefix::X, 4))),
                    Some(true),
                ),
            ]),
        };
        assert_eq!(
            Instruction::new("st1{v0.4s},[x0],x4".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_st1_indexed() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("st1"),
            operands: Vec::from([
                Operand::VectorAccess(RePrefix::V, 1, Arrangement::S, 0),
                Operand::Memory(RePrefix::X, 0, None, None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("st1	{v1.s}[0],[x0]".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_movi() {
        let good_result = Instruction {
            ty: InstructionType::SIMDArithmetic,
            opcode: String::from("movi"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 19, Arrangement::B16),
                Operand::Immediate(0xe1),
            ]),
        };
        assert_eq!(
            Instruction::new("movi v19.16b, #0xe1".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_aese() {
        let good_result = Instruction {
            ty: InstructionType::SIMDArithmetic,
            opcode: String::from("aese"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 0, Arrangement::B16),
                Operand::Vector(RePrefix::V, 18, Arrangement::B16),
            ]),
        };
        assert_eq!(
            Instruction::new("aese v0.16b, v18.16b".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_fmov() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("fmov"),
            operands: Vec::from([
                Operand::VectorAccess(RePrefix::V, 1, Arrangement::D, 1),
                Operand::Register(RePrefix::X, 9),
            ]),
        };
        assert_eq!(
            Instruction::new("fmov v1.d[1], x9".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_ext() {
        let good_result = Instruction {
            ty: InstructionType::SIMDArithmetic,
            opcode: String::from("ext"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 14, Arrangement::B16),
                Operand::Vector(RePrefix::V, 14, Arrangement::B16),
                Operand::Vector(RePrefix::V, 14, Arrangement::B16),
                Operand::Immediate(8),
            ]),
        };
        assert_eq!(
            Instruction::new("ext v14.16b, v14.16b, v14.16b, #8".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_arithmetic() {
        let good_result = Instruction {
            ty: InstructionType::SIMDArithmetic,
            opcode: String::from("eor"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 1, Arrangement::B16),
                Operand::Vector(RePrefix::V, 1, Arrangement::B16),
                Operand::Vector(RePrefix::V, 31, Arrangement::B16),
            ]),
        };
        assert_eq!(
            Instruction::new("eor v1.16b, v1.16b, v31.16b".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_simd_st1_8h() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("st1"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 30, Arrangement::H8),
                Operand::Vector(RePrefix::V, 31, Arrangement::H8),
                Operand::Memory(RePrefix::X, 0, Some(32), None, Some(true)),
            ]),
        };
        assert_eq!(
            Instruction::new("st1.8h { v30, v31 }, [x0], #32".to_string()),
            good_result
        );
    }
    #[test]
    fn test_parse_simd_ushll() {
        let good_result = Instruction {
            ty: InstructionType::SIMDArithmetic,
            opcode: String::from("ushll"),
            operands: Vec::from([
                Operand::Vector(RePrefix::V, 2, Arrangement::H8),
                Operand::Vector(RePrefix::V, 2, Arrangement::H8),
                Operand::Immediate(0),
            ]),
        };
        assert_eq!(
            Instruction::new("ushll.8h v2, v2, #0".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_label() {
        let good_result = Instruction {
            ty: InstructionType::Label,
            opcode: String::from("Loop"),
            operands: Vec::new(),
        };
        assert_eq!(Instruction::new("Loop:".to_string()), good_result);
    }

    #[test]
    fn test_parse_label_with_underscore() {
        let good_result = Instruction {
            ty: InstructionType::Label,
            opcode: String::from("_Loop"),
            operands: Vec::new(),
        };
        assert_eq!(Instruction::new("_Loop:".to_string()), good_result);
    }

    #[test]
    fn test_string_to_int_sums_and_products() {
        assert_eq!(string_to_int("2+1"), 3);
        assert_eq!(string_to_int("8*(2+1)"), 24);
        assert_eq!(string_to_int("8*(1+1)"), 16);
        assert_eq!(string_to_int("8"), 8);
        assert_eq!(string_to_int("8*4"), 32);
    }

    #[test]
    fn test_leading_underscores_distinguish_labels() {
        let public = Instruction::new("_ecp_nistz256_mul_mont:".to_string());
        let internal = Instruction::new("__ecp_nistz256_mul_mont:".to_string());
        assert_ne!(public.opcode, internal.opcode);
    }

    #[test]
    fn test_parse_cset_with_condition() {
        let good_result = Instruction {
            ty: InstructionType::ControlFlow,
            opcode: String::from("cset"),
            operands: Vec::from([
                Operand::Register(RePrefix::W, 0),
                Operand::Label("eq".to_string()),
            ]),
        };
        assert_eq!(Instruction::new("cset w0, eq".to_string()), good_result);
    }

    #[test]
    fn test_parse_def_for_memory_long() {
        let good_result = Instruction {
            ty: InstructionType::Def,
            opcode: String::from(".long"),
            operands: Vec::from([
                Operand::Immediate(0x90befffa),
                Operand::Immediate(0xa4506ceb),
                Operand::Immediate(0xbef9a3f7),
                Operand::Immediate(0xc67178f2),
            ]),
        };
        assert_eq!(
            Instruction::new(".long	0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_globl_def() {
        let good_result = Instruction {
            ty: InstructionType::Def,
            opcode: String::from(".globl"),
            operands: Vec::from([Operand::Label(String::from("_sha256_block_data_order"))]),
        };
        assert_eq!(
            Instruction::new(".globl	_sha256_block_data_order".to_string()),
            good_result
        );
    }

    #[test]
    fn spaced_offset_sum_keeps_every_term() {
        let good_result = Instruction {
            ty: InstructionType::Memory,
            opcode: String::from("strb"),
            operands: Vec::from([
                Operand::Register(RePrefix::W, 13),
                Operand::Memory(RePrefix::X, 23, Some(31), None, None),
            ]),
        };
        assert_eq!(
            Instruction::new("strb w13, [x23, #0 +31]".to_string()),
            good_result
        );
        assert_eq!(
            Instruction::new("strb w13, [x23, #0 + 31]".to_string()),
            good_result
        );
    }

    #[test]
    fn test_parse_rav1d_notation_st1d() {
        let good_result = Instruction {
            ty: InstructionType::SIMDManagement,
            opcode: String::from("st1"),
            operands: Vec::from([
                Operand::VectorAccess(RePrefix::V, 0, Arrangement::D, 1),
                Operand::Memory(
                    RePrefix::X,
                    0,
                    None,
                    Some(Box::new(Operand::Register(RePrefix::X, 4))),
                    Some(true),
                ),
            ]),
        };
        assert_eq!(
            Instruction::new("st1.d	{ v0 }[1], [x0], x4".to_string()),
            good_result
        );
    }
}
