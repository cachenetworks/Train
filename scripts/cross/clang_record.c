/* Stand-in for clang used by scripts/trainself_wine_check.sh: there is no
   Windows clang under Wine, so trainself.exe runs this instead. It appends
   its command line to the file named by TRAIN_CLANG_RECORD and succeeds; the
   script then replays the line with the host clang for x86_64-w64-mingw32. */
#include <stdio.h>
#include <stdlib.h>
#include <windows.h>

int main(void) {
    const char *path = getenv("TRAIN_CLANG_RECORD");
    if (!path) return 2;
    FILE *f = fopen(path, "ab");
    if (!f) return 2;
    fprintf(f, "%s\n", GetCommandLineA());
    fclose(f);
    return 0;
}
