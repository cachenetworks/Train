/* Link the output_buffer fixture with -Wl,--wrap=write on Linux. */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

static unsigned writes;
ssize_t __real_write(int, const void *, size_t);

ssize_t __wrap_write(int fd, const void *p, size_t n) {
    if (fd == STDOUT_FILENO) ++writes;
    return __real_write(fd, p, n);
}

__attribute__((destructor)) static void report(void) {
    fprintf(stderr, "stdout write calls %u\n", writes);
    if (writes != 2) abort();
}
