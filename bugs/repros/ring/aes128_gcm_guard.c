#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>

typedef uint64_t (*kernel_fn)(const uint8_t *in, uint64_t in_bits, uint8_t *out,
                              uint8_t xi[16], uint8_t ivec[16], const uint32_t *rd_keys,
                              const uint64_t *htable, uint32_t rounds);

uint64_t ring_core_0_17_16000__aes_gcm_enc_kernel(const uint8_t *, uint64_t, uint8_t *, uint8_t *,
                                                  uint8_t *, const uint32_t *, const uint64_t *,
                                                  uint32_t);
uint64_t ring_core_0_17_16000__aes_gcm_dec_kernel(const uint8_t *, uint64_t, uint8_t *, uint8_t *,
                                                  uint8_t *, const uint32_t *, const uint64_t *,
                                                  uint32_t);

static uintptr_t key_start;

static void on_fault(int sig, siginfo_t *info, void *context) {
    (void)context;
    uintptr_t at = (uintptr_t)info->si_addr;
    char line[160];
    int n = snprintf(line, sizeof line, "  SIGSEGV(%d) at key + %ld\n", sig, (long)(at - key_start));
    write(1, line, n);
    _exit(3);
}

static int run(const char *name, kernel_fn kernel, size_t key_bytes_before_guard) {
    long page = sysconf(_SC_PAGESIZE);
    uint8_t *region = mmap(NULL, 2 * page, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    if (region == MAP_FAILED || mprotect(region + page, page, PROT_NONE) != 0) {
        perror("mmap");
        return 2;
    }
    uint32_t *rd_keys = (uint32_t *)(region + page - key_bytes_before_guard);
    memset(rd_keys, 0x5a, key_bytes_before_guard);
    key_start = (uintptr_t)rd_keys;
    static uint8_t in[64], out[64], xi[16], ivec[16];
    static uint64_t htable[12];
    printf("%s, AES-128 round keys end %zu bytes before the guard page:\n", name,
           key_bytes_before_guard);
    fflush(stdout);
    uint64_t processed = kernel(in, sizeof in * 8, out, xi, ivec, rd_keys, htable, 10);
    printf("  returned %llu bytes processed, no fault\n", (unsigned long long)processed);
    return 0;
}

int main(int argc, char **argv) {
    struct sigaction action = {0};
    action.sa_sigaction = on_fault;
    action.sa_flags = SA_SIGINFO;
    sigaction(SIGSEGV, &action, NULL);
    sigaction(SIGBUS, &action, NULL);
    kernel_fn kernel = strcmp(argv[1], "dec") == 0 ? ring_core_0_17_16000__aes_gcm_dec_kernel
                                                   : ring_core_0_17_16000__aes_gcm_enc_kernel;
    return run(argv[1], kernel, (size_t)atoi(argv[2]));
}
