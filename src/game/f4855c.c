/* FUNC 0x4855C 0xA8 */
/* RODATA 0xA17C8 */
typedef struct {
    char pad0[0x6C];
    int flags6C;                    /* 0x6C */
    int flags70;                    /* 0x70 */
    char pad74[0x94 - 0x74];
    float x;                        /* 0x94 */
    char pad98[0x9C - 0x98];
    float z;                        /* 0x9C */
    char padA0[0x1AC0 - 0xA0];
    float ox;                       /* 0x1AC0 */
    char pad1AC4[0x1AC8 - 0x1AC4];
    float oz;                       /* 0x1AC8 */
    char pad1ACC[0x5DF8 - 0x1ACC];
    int mode;                       /* 0x5DF8 */
} Obj;

extern float fabsf(float);

/* Limits v to the larger of the object's distances in x and z from its old position. */
void F_4855C(Obj *o, float *out, float v)
{
    int f6C, f70, mode;
    float dx, dz, av;

    f6C = o->flags6C;
    f70 = o->flags70;
    mode = o->mode;
    if ((f6C & 0xC0BF010) != 0x4000000)
        return;
    if (f70 & 0x20001021)
        return;
    if (mode & 2)
        return;
    dx = fabsf(o->x - o->ox);
    dz = fabsf(o->z - o->oz);
    av = fabsf(v);
    dx = dx > dz ? dx : dz;
    if (dx < av) {
        if (v >= 0.0)
            v = dx;
        else
            v = -dx;
    }
    *out = v;
}
