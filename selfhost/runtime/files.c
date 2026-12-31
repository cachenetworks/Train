#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#ifdef _WIN32
#include <fcntl.h>
#include <io.h>
#endif

/*
 * Read-only file access for the self-hosted module loader. The compiled
 * program builds one path a byte at a time, opens it, streams the bytes, and
 * closes it. Only one file is open at a time. Nothing is ever written.
 */
#define LOCO_PATH_MAX 4096

static char loco_path[LOCO_PATH_MAX + 1];
static size_t loco_path_len;
static FILE *loco_file;

void loco_path_clear(void) {
    loco_path_len = 0;
    loco_path[0] = 0;
}

/* Append one byte. NUL, and paths longer than LOCO_PATH_MAX, are rejected by
 * making the later open fail rather than by truncating silently. */
void loco_path_push(int byte) {
    if (byte <= 0 || byte > 255 || loco_path_len >= LOCO_PATH_MAX) {
        loco_path_len = LOCO_PATH_MAX + 1;
        return;
    }
    loco_path[loco_path_len++] = (char)byte;
    loco_path[loco_path_len] = 0;
}

/* Open the assembled path for reading. Returns 1 on success, 0 if the path is
 * invalid or cannot be opened (not found, a directory, no permission). */
int loco_file_open(void) {
    if (loco_file) {
        fclose(loco_file);
        loco_file = NULL;
    }
    if (loco_path_len == 0 || loco_path_len > LOCO_PATH_MAX) return 0;
    loco_file = fopen(loco_path, "rb");
    if (!loco_file) return 0;
    /* A directory can open on some systems and only fail when read. */
    if (fgetc(loco_file) == EOF && ferror(loco_file)) {
        fclose(loco_file);
        loco_file = NULL;
        return 0;
    }
    rewind(loco_file);
    return 1;
}

/* Next byte as 0..255, -1 at end of file; exits with status 102 on an I/O error. */
int loco_file_next(void) {
    if (!loco_file) return -1;
    int byte = fgetc(loco_file);
    if (byte == EOF && ferror(loco_file)) {
        fputs("train: failed to read a source file\n", stderr);
        exit(102);
    }
    return byte;
}

/* The legacy C shim keeps the same bounded full-stream ABI; it does not
 * need the LLVM implementation's buffered optimization. */
int loco_file_next_buffered(uint64_t limit) {
    return limit ? loco_file_next() : -1;
}

void loco_file_close(void) {
    if (loco_file) fclose(loco_file);
    loco_file = NULL;
}

/* Byte `index` of the TRAIN_RAILWAY environment variable (the Railway
 * standard library directory), or -1 past its end or when it is unset. */
int loco_env_railway(int index) {
    const char *dir = getenv("TRAIN_RAILWAY");
    if (!dir || index < 0) return -1;
    size_t length = strlen(dir);
    if ((size_t)index >= length) return -1;
    return (unsigned char)dir[index];
}
