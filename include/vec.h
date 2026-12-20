/* Vectors. Angles are 16-bit everywhere, 0x10000 is a full turn; a matrix is float[12]: three rows
   of three, then the place. */
#ifndef VEC_H
#define VEC_H

typedef struct {
    float x, y;
} Vec2;

typedef struct {
    float x, y, z;
} Vec3;

#endif
