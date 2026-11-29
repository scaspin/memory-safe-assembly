#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/mman.h>
#include <sys/wait.h>

extern int pq_gen_neon(long vects, long len, void **array);

static unsigned char *safe_page(void) {
    long pg = sysconf(_SC_PAGESIZE);
    unsigned char *p = mmap(0, pg, PROT_READ | PROT_WRITE,
                            MAP_PRIVATE | MAP_ANON, -1, 0);
    memset(p, 0xA5, pg);
    return p;
}

/* buffer of exactly `nbytes` writable bytes, immediately followed by a PROT_NONE guard page */
static unsigned char *guarded(size_t nbytes) {
    long pg = sysconf(_SC_PAGESIZE);
    unsigned char *p = mmap(0, 2 * pg, PROT_READ | PROT_WRITE,
                            MAP_PRIVATE | MAP_ANON, -1, 0);
    mprotect(p + pg, pg, PROT_NONE);
    return p + pg - nbytes;        /* exactly nbytes readable/writable, then the guard */
}

/* vects=3 -> one source, P, Q. Q is given exactly q_bytes before a guard page. */
static int run_case(const char *label, long len, size_t q_bytes) {
    unsigned char *src = safe_page();
    unsigned char *P   = safe_page();
    unsigned char *Q   = guarded(q_bytes);
    void *array[3] = { src, P, Q };

    pid_t pid = fork();
    if (pid == 0) {
        pq_gen_neon(3, len, array);   /* P = data, Q = P+Q RAID parity of one data vector */
        _exit(0);
    }
    int st; waitpid(pid, &st, 0);
    if (WIFSIGNALED(st)) {
        printf("%-34s len=%-3ld Q=%zuB  -> SIGNAL %d (%s)\n",
               label, len, q_bytes, WTERMSIG(st),
               WTERMSIG(st) == 10 ? "SIGBUS" : WTERMSIG(st) == 11 ? "SIGSEGV" : "?");
        return 1;
    }
    printf("%-34s len=%-3ld Q=%zuB  -> exit %d (survived)\n",
           label, len, q_bytes, WEXITSTATUS(st));
    return 0;
}

int main(void) {
    /* control: len is a multiple of 16; a 16-byte Q is written exactly, no overflow */
    run_case("control len%16==0", 16, 16);
    /* bug: len=8 (not a multiple of 16); the do-while stores a full 16 bytes to Q */
    run_case("BUG len%16!=0 (8)", 8, 8);
    /* bug: len=136 = 128 + 8; overflows the same way after the 128-byte loop */
    run_case("BUG len%16!=0 (136)", 136, 136);
    return 0;
}
