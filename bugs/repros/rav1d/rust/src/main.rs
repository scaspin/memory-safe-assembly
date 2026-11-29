use std::env;
use std::ffi::c_void;
use std::os::unix::process::ExitStatusExt;
use std::process::Command;
use std::ptr;

extern "C" {
    fn dav1d_ipred_z2_fill1_8bpc_neon(
        dst: *mut u8,
        stride: isize,
        top: *const u8,
        left: *const u8,
        width: i32,
        height: i32,
        dx: i32,
        dy: i32,
    );
    fn mmap(addr: *mut c_void, len: usize, prot: i32, flags: i32, fd: i32, off: i64)
        -> *mut c_void;
    fn mprotect(addr: *mut c_void, len: usize, prot: i32) -> i32;
    fn sysconf(name: i32) -> i64;
}

#[no_mangle]
static dav1d_sm_weights: [u8; 128] = [0; 128];
#[no_mangle]
static dav1d_filter_intra_taps: [[i8; 64]; 5] = [[0; 64]; 5];

const PROT_NONE: i32 = 0;
const PROT_READ_WRITE: i32 = 1 | 2;
const MAP_PRIVATE: i32 = 2;
#[cfg(target_os = "macos")]
const MAP_ANON: i32 = 0x1000;
#[cfg(target_os = "linux")]
const MAP_ANON: i32 = 0x20;
#[cfg(target_os = "macos")]
const SC_PAGESIZE: i32 = 29;
#[cfg(target_os = "linux")]
const SC_PAGESIZE: i32 = 30;

const DR_INTRA_DERIVATIVE: [u16; 44] = [
    0, 1023, 0, 547, 372, 0, 0, 273, 215, 0, 178, 151, 0, 132, 116, 0, 102, 0, 90, 80, 0, 71, 64,
    0, 57, 51, 0, 45, 0, 40, 35, 0, 31, 27, 0, 23, 19, 0, 15, 0, 11, 0, 7, 3,
];

const TOP_OFFSET: usize = 64 + 1;
const LEFT_OFFSET: usize = 2 * (64 + 1);

const TX_SIZES: [(i32, i32); 19] = [
    (4, 4),
    (8, 8),
    (16, 16),
    (32, 32),
    (64, 64),
    (4, 8),
    (8, 4),
    (8, 16),
    (16, 8),
    (16, 32),
    (32, 16),
    (32, 64),
    (64, 32),
    (4, 16),
    (16, 4),
    (8, 32),
    (32, 8),
    (16, 64),
    (64, 16),
];

const BASE_ANGLES: [i32; 5] = [90, 113, 135, 157, 180];

fn derivatives(angle: i32) -> (i32, i32) {
    let dx = DR_INTRA_DERIVATIVE[((180 - angle) >> 1) as usize] as i32;
    let dy = DR_INTRA_DERIVATIVE[((angle - 90) >> 1) as usize] as i32;
    (dx, dy)
}

fn buf_after_guard_page(slack: usize) -> &'static mut [u8; 3 * (64 + 1)] {
    unsafe {
        let page = sysconf(SC_PAGESIZE) as usize;
        let region = mmap(ptr::null_mut(), 2 * page, PROT_READ_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
        assert!(!region.is_null() && region as isize != -1, "mmap failed");
        assert_eq!(mprotect(region, page, PROT_NONE), 0, "mprotect failed");
        &mut *(region.cast::<u8>().add(page + slack).cast())
    }
}

fn predict(width: i32, height: i32, angle: i32, slack: usize) {
    let buf = buf_after_guard_page(slack);
    for (i, pixel) in buf.iter_mut().enumerate() {
        *pixel = (i * 7 + 3) as u8;
    }
    let top = &buf[TOP_OFFSET..];
    let left = &buf[LEFT_OFFSET..];
    let (dx, dy) = derivatives(angle);
    let mut dst = [0u8; 64 * 64];
    unsafe {
        dav1d_ipred_z2_fill1_8bpc_neon(
            dst.as_mut_ptr(),
            64,
            top.as_ptr(),
            left.as_ptr(),
            width,
            height,
            dx,
            dy,
        );
    }
}

fn faults(width: i32, height: i32, angle: i32, slack: usize) -> Option<i32> {
    let status = Command::new(env::current_exe().unwrap())
        .args([width, height, angle, slack as i32].map(|n| n.to_string()))
        .status()
        .unwrap();
    status.signal()
}

fn sweep() -> bool {
    let mut cases = 0;
    let mut faulting = 0;
    for &(width, height) in &TX_SIZES {
        for base in BASE_ANGLES {
            for delta in -3..=3 {
                let angle = base + 3 * delta;
                if angle <= 90 || angle >= 180 {
                    continue;
                }
                cases += 1;
                if faults(width, height, angle, 0).is_none() {
                    continue;
                }
                faulting += 1;
                let bytes_before_buf = (1..).find(|&s| faults(width, height, angle, s).is_none()).unwrap();
                let (dx, dy) = derivatives(angle);
                println!(
                    "FAULT {width:2}x{height:<2} angle {angle:3} dx {dx:4} dy {dy:4}: reads {bytes_before_buf} byte(s) before buf"
                );
            }
        }
    }
    println!("{faulting} of {cases} (tx size, angle) cases read before buf[0]");
    faulting > 0
}

fn main() {
    let args: Vec<i32> = env::args().skip(1).map(|a| a.parse().unwrap()).collect();
    match args[..] {
        [width, height, angle, slack] => predict(width, height, angle, slack as usize),
        [] => {
            for slack in [4, 3] {
                let outcome = match faults(64, 16, 171, slack) {
                    Some(signal) => format!("killed by signal {signal}"),
                    None => "ok".into(),
                };
                println!("64x16 angle 171, {slack} byte(s) mapped before buf: {outcome}");
            }
            if sweep() {
                std::process::exit(1);
            }
        }
        _ => panic!("usage: z2_fill1_underread [width height angle slack]"),
    }
}
