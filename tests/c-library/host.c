/* Loads the library named by argv[1] at run time, as other languages do, and
 * calls every function of mathy.train. With a second argument it makes the
 * library panic. Exits with 1 at the first wrong answer. */
#include "mathy.h"
#include <stdio.h>
#include <stdlib.h>

#ifdef _WIN32
#include <windows.h>
static void *load(const char *path) { return (void *)LoadLibraryA(path); }
static void *find(void *lib, const char *name) { return (void *)GetProcAddress((HMODULE)lib, name); }
#else
#include <dlfcn.h>
#include <pthread.h>
static void *load(const char *path) { return dlopen(path, RTLD_NOW); }
static void *find(void *lib, const char *name) { return dlsym(lib, name); }
#endif

#define CHECK(ok) do { if (!(ok)) { fprintf(stderr, "wrong: %s\n", #ok); exit(1); } } while (0)

typedef double (*mix_fn)(int8_t, uint8_t, int16_t, bool, float, double);
static mix_fn p_mix;

static void busy(void) {
    int i;
    for (i = 0; i < 1000; i++) CHECK(p_mix(-3, 250, -300, true, 0.5f, 0.25) == -52.25);
}

#ifdef _WIN32
static DWORD WINAPI work(LPVOID p) { (void)p; busy(); return 0; }
#else
static void *work(void *p) { busy(); return p; }
#endif

/* Threads that Train knows nothing about. */
static void threads(void) {
    int i;
#ifdef _WIN32
    HANDLE t[4];
    for (i = 0; i < 4; i++) t[i] = CreateThread(NULL, 0, work, NULL, 0, NULL);
    for (i = 0; i < 4; i++) { WaitForSingleObject(t[i], INFINITE); CloseHandle(t[i]); }
#else
    pthread_t t[4];
    for (i = 0; i < 4; i++) CHECK(pthread_create(&t[i], NULL, work, NULL) == 0);
    for (i = 0; i < 4; i++) pthread_join(t[i], NULL);
#endif
}

int main(int argc, char **argv) {
    void *lib = argc > 1 ? load(argv[1]) : NULL;
    if (!lib) { fprintf(stderr, "cannot load the library\n"); return 2; }
    /* Only the exported functions can be found. */
    CHECK(!find(lib, "square") && !find(lib, "fn_square") && !find(lib, "rt_out"));
    p_mix = (mix_fn)find(lib, "mix");
    CHECK(p_mix);
    CHECK(((int64_t (*)(int64_t))find(lib, "sum_squares"))(10) == 385);
    CHECK(p_mix(-3, 250, -300, true, 0.5f, 0.25) == -52.25);
    CHECK(p_mix(-3, 250, -300, false, 0.5f, 0.25) == 52.25);
    CHECK(((bool (*)(int8_t))find(lib, "negative"))(-1));
    CHECK(!((bool (*)(int8_t))find(lib, "negative"))(1));
    CHECK(((int8_t (*)(int32_t))find(lib, "low"))(-150) == -50);
    CHECK(((float (*)(float))find(lib, "half"))(3.0f) == 1.5f);
    CHECK(((uint64_t (*)(void))find(lib, "top"))() == UINT64_MAX);
    CHECK(((int64_t (*)(uint64_t))find(lib, "at"))(2) == 30);
    {
        int32_t list[4] = {-7, 40000, -2, 9};
        uint16_t below = 99;
        int32_t *(*survey)(int32_t *, int64_t, uint16_t *) =
            (int32_t *(*)(int32_t *, int64_t, uint16_t *))find(lib, "survey");
        CHECK(survey(list, 4, &below) == &list[1] && below == 2);
        CHECK(survey(list, 0, &below) == NULL && below == 0);
    }
    threads();
    ((void (*)(uint32_t))find(lib, "greet"))(2);
    if (argc > 2) ((int64_t (*)(uint64_t))find(lib, "at"))(9);
    fflush(stdout);
    fprintf(stderr, "done\n");
    return 0;
}
