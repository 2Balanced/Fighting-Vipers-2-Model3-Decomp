/* FUNC 0x422A0 0x130 */
typedef struct {
    char pad0[3];
    unsigned char b3;              /* 0x3 */
    unsigned char b4;              /* 0x4 */
    char pad5[3];
} Cmd;                             /* 0x8 */

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xEA4 - 4];
    int wEA4;                      /* 0xEA4 */
    char padEA8[0x5FAC - 0xEA8];
    int w5FAC;                     /* 0x5FAC */
    float *p5FB0, *p5FB4;          /* 0x5FB0 */
    char pad5FB8[0x6338 - 0x5FB8];
    float m6338[28][12];           /* 0x6338 */
} Player;

register Player *g asm("r14");

void F_422A0(int a, int b, Cmd **pp)
{
    Cmd *p = *pp;
    unsigned char k;

    if (p->b3 == 0) {
        g->w5FAC = 0;
        g->p5FB0 = 0;
        g->p5FB4 = 0;
    } else {
        k = p->b4;
        if (!(g->w5FAC & 0x20) && (g->w0 & 0x2000000))
            k ^= 2;
        if (k & 2)
            g->wEA4 = -4;
        else
            g->wEA4 = -0xD;
        switch (k) {
        case 0x12:
            g->p5FB0 = g->m6338[24];
            g->p5FB4 = g->m6338[25];
            break;
        case 0xA:
            g->p5FB0 = g->m6338[7];
            break;
        case 6:
            g->p5FB0 = g->m6338[17];
            break;
        case 0x10:
            g->p5FB0 = g->m6338[26];
            g->p5FB4 = g->m6338[27];
            break;
        case 8:
            g->p5FB0 = g->m6338[11];
            break;
        case 4:
            g->p5FB0 = g->m6338[22];
            break;
        default:
            g->p5FB0 = 0;
            break;
        }
        k |= 1;
        g->w5FAC |= k;
    }
    p++;
    *pp = p;
}
