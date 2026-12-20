/* FUNC 0x688D0 0x184 */
/* RODATA 0xB21D8 */
typedef struct {
    char pad0[0x3C];
    float f3C, f40, f44;           /* 0x3C */
    char pad48[0x50 - 0x48];
    float f50;                     /* 0x50 */
    char pad54[0x60 - 0x54];
    short s60, s62;                /* 0x60 */
} Obj;

typedef struct {
    char pad0[0xC];
    short sC;                      /* 0xC */
    char padE[0xB8 - 0xE];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0x19C8 - 0xB9];
    signed char b19C8;             /* 0x19C8 */
    char pad19C9[0x1A6A - 0x19C9];
    short s1A6A;                   /* 0x1A6A */
    char pad1A6C[0x6068 - 0x1A6C];
    float f6068;                   /* 0x6068 */
    char pad606C[4];
    short s6070;                   /* 0x6070 */
} Player;

register Player *g asm("r14");

extern const float D_B20B4[];
extern const unsigned short D_B2134[];
extern float cos_angle(short), sin_angle(short);
extern float length2(float, float);
extern int atan2_angle(float, float);

void F_688D0(Obj *p)
{
    int i = g->b19C8;
    short a = g->s6070;
    short b;
    float r, x, y, z, d;

    r = g->f6068;
    b = g->sC + (D_B2134[i] + g->s1A6A);
    d = D_B20B4[i];
    g->b19C8 = (i + 1) & 0x1F;
    x = r * cos_angle(a) + d;
    y = r * sin_angle(a) + d;
    z = x * cos_angle(b);
    x = -x * sin_angle(b);
    y += 2.0 / p->f50 * 0.2 * y;
    p->f44 = z;
    p->f40 = y;
    p->f3C = x;
    if (g->bB8 == 12 || g->bB8 == 13) {
        p->s60 = atan2_angle(length2(x, z), -y);
        p->s62 = atan2_angle(x, -z) + 0x4000;
    }
}
