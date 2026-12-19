#include <stdio.h>
#include <stdlib.h>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

void loco_input_reject(void) { exit(1); }

/* Return bytes as 0..255, EOF as -1, and terminate on an actual I/O error. */
int loco_input_next(void) {
#ifdef _WIN32
    static int binary;
    if (!binary) {
        if (_setmode(_fileno(stdin), _O_BINARY) == -1) {
            perror("train: stdin");
            exit(102);
        }
        binary = 1;
    }
#endif
    int byte = getchar();
    if (byte == EOF && ferror(stdin)) {
        fputs("train: failed to read source from stdin\n", stderr);
        exit(102);
    }
    return byte;
}
