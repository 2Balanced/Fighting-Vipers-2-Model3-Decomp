/* FUNC 0x47BA8 0xAC */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad00[0x10];
    float f010;                     /* 0x10 */
    char pad14[0x18 - 0x14];
    float f018;                     /* 0x18 */
    char pad1C[0x94 - 0x1C];
    float f094;                     /* 0x94 */
    char pad98[0x9C - 0x98];
    float f09C;                     /* 0x9C */
    char padA0[0xDBC - 0xA0];
    Vec *pts;                       /* 0xDBC */
    char padE0[0xDFC - 0xDC0];
    float fDFC;                     /* 0xDFC */
    float fE00;                     /* 0xE00 */
    float fE04;                     /* 0xE04 */
    char padE8[0xEA0 - 0xE08];
    unsigned int count;             /* 0xEA0 */
} Obj;

void F_47BA8(Obj *p, float dx, float dy, float dz)
{
    Vec *v;
    unsigned int i;

    p->fDFC += dx;
    p->fE00 += dy;
    p->f010 += dx;
    p->fE04 += dz;
    p->f018 += dz;
    p->f094 += dx;
    p->f09C += dz;
    v = p->pts;
    for (i = 0; i < p->count; i++, v++) {
        v->x += dx;
        v->y += dy;
        v->z += dz;
    }
}
