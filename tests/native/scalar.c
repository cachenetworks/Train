#include <stdint.h>

int64_t fixture_mix(int32_t x, uint32_t y, double z) {
    return (int64_t)x + (int64_t)y + (int64_t)z;
}

float fixture_scale(float x, float y) {
    return x * y;
}

int8_t fixture_i8(int8_t x, uint8_t y, int16_t z, uint16_t w) {
    return x == -120 && y == 250 && z == -30000 && w == 65000 ? -99 : 0;
}

uint8_t fixture_u8(void) { return 251; }
int16_t fixture_i16(void) { return -31001; }
uint16_t fixture_u16(void) { return 65123; }
void fixture_void(void) {}

#include <stdbool.h>
#include <string.h>

bool fixture_bool(bool flag, const char *text) {
    return flag && strcmp(text, "signal") == 0;
}
