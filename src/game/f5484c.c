/* FUNC 0x5484C 0x180 */
/* RODATA 0xA25A0 */
typedef struct {
    char pad0[0x19E0];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A3A - 0x19E4];
    short s1A3A;                   /* 0x1A3A */
    char pad1A3C[0x1A6C - 0x1A3C];
    short s1A6C;                   /* 0x1A6C */
    char pad1A6E[0x238C - 0x1A6E];
    float f238C;                   /* 0x238C */
    char b2390[0x540];             /* 0x2390 */
    char b28D0[10][0x540];         /* 0x28D0 */
    unsigned char b5D50;           /* 0x5D50 */
} Player;

register Player *g asm("r14");

extern void F_54718(void *, void *, short);

int F_5484C(int a, int b)
{
    char *q = g->b2390;
    char *s;
    short c;

    switch (g->s1A3A) {
    case 0:
        if (b != 0)
            s = g->b28D0[5];
        else
            s = g->b28D0[0];
        break;
    case 0x80:
        if (b != 0)
            s = g->b28D0[6];
        else
            s = g->b28D0[1];
        break;
    case 3:
        if (b != 0)
            s = g->b28D0[7];
        else
            s = g->b28D0[2];
        break;
    case 0x83:
        if (b != 0)
            s = g->b28D0[8];
        else
            s = g->b28D0[3];
        break;
    case 4:
        if (b != 0)
            s = g->b28D0[9];
        else
            s = g->b28D0[4];
        break;
    case 1:
    case 2:
    case 0x7F:
    case 0x81:
    case 0x82:
    default:
        return a;
    }
    c = 0;
    if ((g->w19E0 & 0x2000800) != 0x800)
        c = -g->s1A6C;
    F_54718(s, q, c);
    g->f238C = 1.0 / g->b5D50;
    return a | 0x20;
}
