/* FUNC 0x43618 0x6C */
/* RODATA 0xA1570 */
typedef struct {
    char pad0[1];
    unsigned char flag;                 /* 0x1 */
    char pad1[0x4 - 0x2];
    unsigned short a;                   /* 0x4 */
    unsigned short b;                   /* 0x6 */
    unsigned short c;                   /* 0x8 */
    unsigned short d;                   /* 0xA */
    float e;                            /* 0xC */
    float f;                            /* 0x10 */
    float g;                            /* 0x14 */
    float h;                            /* 0x18 */
} Src;

typedef struct {
    char pad0[0x10C];
    float f10C;                         /* 0x10C */
    char pad1[0x1A04 - 0x110];
    float f1A04;                        /* 0x1A04 */
    float f1A08;                        /* 0x1A08 */
    char pad2[0x1A20 - 0x1A0C];
    float f1A20;                        /* 0x1A20 */
    char pad3[0x1A32 - 0x1A24];
    unsigned short s1A32;               /* 0x1A32 */
    unsigned short s1A34;               /* 0x1A34 */
    unsigned short s1A36;               /* 0x1A36 */
    char pad4[0x1A42 - 0x1A38];
    unsigned short s1A42;               /* 0x1A42 */
    char pad5[0x1A72 - 0x1A44];
    unsigned char b1A72;                /* 0x1A72 */
} G;

register G *g asm("r14");
extern float D_5813E8;

float *F_43618(Src *s)
{
    float t;

    g->s1A32 = s->a;
    g->s1A34 = s->b;
    g->s1A36 = s->c;
    g->f1A04 = s->e;
    g->b1A72 = s->flag;
    g->s1A42 = s->d;
    g->f1A20 = s->g;
    t = s->f;
    g->f1A08 = t + 1.0f;
    g->f10C = -(t * D_5813E8);
    return &s->h;
}
