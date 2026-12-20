/* FUNC 0x4211C 0xE0 */
typedef struct {
    int op;                        /* 0x0 */
    short s4;                      /* 0x4 */
    short s6;                      /* 0x6 */
} Cmd;

typedef struct {
    char pad0[0xC];
    short sC;                      /* 0xC */
    char padE[0x10 - 0xE];
    float f10;                     /* 0x10 */
    char pad14[0x18 - 0x14];
    float f18;                     /* 0x18 */
    char pad1C[0x94 - 0x1C];
    float f94;                     /* 0x94 */
    char pad98[0x9C - 0x98];
    float f9C;                     /* 0x9C */
    char padA0[0x1A7A - 0xA0];
    unsigned char b1A7A;           /* 0x1A7A */
    char pad1A7B;
    short h1A7C[3];                /* 0x1A7C */
} Player;

register Player *g asm("r14");

extern unsigned int D_58FD4C, D_58FD50;
extern float sin_angle(short);
extern float cos_angle(short);

/* Script command: turns the angle at 0xC by the step for the level in 0x1A7A plus the command's value, and
   rotates the position (0x10, 0x18) about (0x94, 0x9C) by the change. */
void F_4211C(int a, int b, Cmd **pp)
{
    Cmd *p = *pp;
    short ang, d, old, t;
    short *tb;
    float s, c, r, cx, cz, x, z;

    if (!(D_58FD4C & 0xC0000) && !(D_58FD50 & 0x18000)) {
        tb = &g->h1A7C[-1];
        ang = p->s4;
        t = tb[g->b1A7A & 3];
        ang += t;
        old = g->sC;
        d = old - ang;
        g->sC = ang;
        s = sin_angle(d);
        c = cos_angle(d);
        x = g->f10;
        z = g->f18;
        cx = g->f94;
        cz = g->f9C;
        x = cx - x;
        z = cz - z;
        r = x * c - z * s;
        z = x * s + z * c;
        x = cx - r;
        z = cz - z;
        g->f10 = x;
        g->f18 = z;
    }
    p++;
    *pp = p;
}
