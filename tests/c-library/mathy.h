/* The C functions of the Train library mathy. Written by train; do not edit. */
#ifndef TRAIN_LIBRARY_MATHY_H
#define TRAIN_LIBRARY_MATHY_H

#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

int64_t at(uint64_t /* i */);
void greet(uint32_t /* times */);
float half(float /* int */);
int8_t low(int32_t /* x */);
double mix(int8_t /* a */, uint8_t /* b */, int16_t /* c */, bool /* d */, float /* e */, double /* f */);
bool negative(int8_t /* x */);
int64_t sum_squares(int64_t /* n */);
int32_t * survey(int32_t * /* list */, int64_t /* n */, uint16_t * /* below */);
uint64_t top(void);

#ifdef __cplusplus
}
#endif

#endif
