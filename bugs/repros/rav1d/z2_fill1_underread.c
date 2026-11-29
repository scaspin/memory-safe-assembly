#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/wait.h>
#include <unistd.h>

void dav1d_ipred_z2_fill1_8bpc_neon(uint8_t *dst, ptrdiff_t stride,
                                    const uint8_t *top, const uint8_t *left,
                                    int width, int height, int dx, int dy);

const uint8_t dav1d_sm_weights[128];
const int8_t dav1d_filter_intra_taps[5][64];

static const uint16_t dr_intra_derivative[44] = {
    0, 1023, 0, 547, 372, 0, 0, 273, 215, 0, 178, 151, 0, 132, 116, 0, 102, 0, 90, 80, 0, 71, 64,
    0, 57, 51, 0, 45, 0, 40, 35, 0, 31, 27, 0, 23, 19, 0, 15, 0, 11, 0, 7, 3,
};

enum { BUF_LEN = 3 * (64 + 1), TOP_OFFSET = 64 + 1, LEFT_OFFSET = 2 * (64 + 1) };

static long page_size;
static uint8_t *guarded_region;

static uint8_t *buf_with_slack(int slack) {
    uint8_t *buf = guarded_region + page_size + slack;
    for (int i = 0; i < BUF_LEN; i++)
        buf[i] = (uint8_t)(i * 7 + 3);
    return buf;
}

static int run_in_child(int width, int height, int angle, int slack) {
    pid_t pid = fork();
    if (pid == 0) {
        int dy = dr_intra_derivative[(angle - 90) >> 1];
        int dx = dr_intra_derivative[(180 - angle) >> 1];
        uint8_t *buf = buf_with_slack(slack);
        uint8_t dst[64 * 64];
        dav1d_ipred_z2_fill1_8bpc_neon(dst, 64, buf + TOP_OFFSET, buf + LEFT_OFFSET,
                                       width, height, dx, dy);
        _exit(0);
    }
    int status;
    waitpid(pid, &status, 0);
    return WIFSIGNALED(status) ? WTERMSIG(status) : 0;
}

static const int tx_sizes[][2] = {
    {4, 4},   {8, 8},   {16, 16}, {32, 32}, {64, 64}, {4, 8},   {8, 4},
    {8, 16},  {16, 8},  {16, 32}, {32, 16}, {32, 64}, {64, 32}, {4, 16},
    {16, 4},  {8, 32},  {32, 8},  {16, 64}, {64, 16},
};

static const int base_angles[] = {90, 113, 135, 157, 180};

int main(int argc, char **argv) {
    page_size = sysconf(_SC_PAGESIZE);
    guarded_region = mmap(NULL, 2 * page_size, PROT_READ | PROT_WRITE,
                          MAP_PRIVATE | MAP_ANON, -1, 0);
    mprotect(guarded_region, page_size, PROT_NONE);

    if (argc == 5) {
        int sig = run_in_child(atoi(argv[1]), atoi(argv[2]), atoi(argv[3]), atoi(argv[4]));
        printf("%sx%s angle %s slack %s: %s\n", argv[1], argv[2], argv[3], argv[4],
               sig ? strsignal(sig) : "ok");
        return sig ? 1 : 0;
    }

    int cases = 0, faulting = 0;
    for (size_t t = 0; t < sizeof tx_sizes / sizeof *tx_sizes; t++) {
        for (size_t b = 0; b < sizeof base_angles / sizeof *base_angles; b++) {
            for (int delta = -3; delta <= 3; delta++) {
                int width = tx_sizes[t][0], height = tx_sizes[t][1];
                int angle = base_angles[b] + 3 * delta;
                if (angle <= 90 || angle >= 180)
                    continue;
                cases++;
                if (!run_in_child(width, height, angle, 0))
                    continue;
                faulting++;
                int slack = 1;
                while (run_in_child(width, height, angle, slack))
                    slack++;
                printf("FAULT %2dx%-2d angle %3d dx %4d dy %4d: reads %d byte(s) before buf\n",
                       width, height, angle, dr_intra_derivative[(180 - angle) >> 1],
                       dr_intra_derivative[(angle - 90) >> 1], slack);
            }
        }
    }
    printf("%d of %d (tx size, angle) cases read before buf[0]\n", faulting, cases);
    return faulting ? 1 : 0;
}
