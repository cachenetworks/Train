// Every shape goes to C as a value and comes back changed (tests/c-by-value).
#include <stdbool.h>
typedef struct { int a; int b; } Pair;
Pair next_Pair(Pair v) { v.a += 1; v.b += 2; return v; }
typedef struct { float a; float b; } Vec2;
Vec2 next_Vec2(Vec2 v) { v.a += 1; v.b += 2; return v; }
typedef struct { float a; float b; float c; } Vec3;
Vec3 next_Vec3(Vec3 v) { v.a += 1; v.b += 2; v.c += 3; return v; }
typedef struct { float a; float b; float c; float d; } Vec4;
Vec4 next_Vec4(Vec4 v) { v.a += 1; v.b += 2; v.c += 3; v.d += 4; return v; }
typedef struct { double a; double b; } Point;
Point next_Point(Point v) { v.a += 1; v.b += 2; return v; }
typedef struct { long long a; double b; } Mixed;
Mixed next_Mixed(Mixed v) { v.a += 1; v.b += 2; return v; }
typedef struct { double a; unsigned b; } Mixed2;
Mixed2 next_Mixed2(Mixed2 v) { v.a += 1; v.b += 2; return v; }
typedef struct { int a; float b; } Half;
Half next_Half(Half v) { v.a += 1; v.b += 2; return v; }
typedef struct { unsigned char a; unsigned char b; unsigned char c; } Color;
Color next_Color(Color v) { v.a += 1; v.b += 2; v.c += 3; return v; }
typedef struct { unsigned char a; unsigned char b; unsigned char c; unsigned char d; } Rgba;
Rgba next_Rgba(Rgba v) { v.a += 1; v.b += 2; v.c += 3; v.d += 4; return v; }
typedef struct { short a; } One;
One next_One(One v) { v.a += 1; return v; }
typedef struct { signed char a; short b; float c; long long d; } Small;
Small next_Small(Small v) { v.a += 1; v.b += 2; v.c += 3; v.d += 4; return v; }
typedef struct { long long a; double b; int c; } Large;
Large next_Large(Large v) { v.a += 1; v.b += 2; v.c += 3; return v; }
typedef struct { double a; double b; double c; double d; } Matrix;
Matrix next_Matrix(Matrix v) { v.a += 1; v.b += 2; v.c += 3; v.d += 4; return v; }
typedef struct { Vec2 at; int row[3]; bool on; } Nested;
Nested turn(Nested v) { float x = v.at.a; v.at.a = v.at.b; v.at.b = x; v.row[0] += v.row[2]; v.on = !v.on; return v; }
typedef union { int whole; float part; } Number;
Number half(Number v) { v.part /= 2; return v; }
// More than the registers hold: a struct is in them as a whole or not at all.
long long many(long long a, long long b, long long c, long long d, long long e, Mixed f, Pair g, long long h, Pair i) {
    return a + 2 * b + 3 * c + 4 * d + 5 * e + 6 * f.a + 7 * (long long)f.b + 8 * g.a + 9 * g.b + 10 * h + 11 * i.a + 12 * i.b;
}
typedef struct { long long a, b; } Two;
long long split(long long a, long long b, long long c, long long d, long long e, Two f, long long g, Two h) {
    return a + 2 * b + 3 * c + 4 * d + 5 * e + 6 * f.a + 7 * f.b + 8 * g + 9 * h.a + 10 * h.b;
}
double floats(double a, double b, double c, double d, double e, double f, double g, Vec4 h, double i, Vec2 j, Large k) {
    return a + 2 * b + 3 * c + 4 * d + 5 * e + 6 * f + 7 * g + 8 * h.a + 9 * h.b + 10 * h.c + 11 * h.d + 12 * i + 13 * j.a + 14 * j.b + k.a + k.b + k.c;
}
Large build(int a, Point p, const char *text) { Large v = { a, p.a + p.b, text[0] }; return v; }
static Pair last;
void keep(Pair v, bool twice) { last = v; if (twice) last.a *= 2; }
Pair kept(void) { return last; }
