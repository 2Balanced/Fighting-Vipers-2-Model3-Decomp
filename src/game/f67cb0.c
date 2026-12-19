/* FUNC 0x67CB0 0x12C */
typedef struct {
    char pad0[0x4C];
    float f4C, f50, f54;           /* 0x4C */
    char pad58[0x62 - 0x58];
    short s62, s64;                /* 0x62 */
} Chara;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0xA0 - 9];
    float fA0;                     /* 0xA0 */
    char padA4[0xB8 - 0xA4];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF2C - 0xB9];
    float fF2C, fF30, fF34;        /* 0xF2C */
    char padF38[0xF40 - 0xF38];
    short sF40, sF42;              /* 0xF40 */
    int wF44;                      /* 0xF44 */
} Player;

register Player *g asm("r14");

extern Chara *D_7F9CC[];
extern int D_58142C;
extern unsigned char D_58145F;
extern void F_68768(void);

void F_67CB0(void)
{
    Chara *p = D_7F9CC[g->bB8];
    int n;

    if (D_58142C == 0)
        D_58142C = 1;
    if (D_58145F == 1 << g->b8)
        n = 4;
    else
        n = D_58142C;
    g->sF40 = p->s62 * n;
    g->sF42 = p->s64 * n;
    g->fF34 = g->fA0 = p->f4C;
    g->fF2C = p->f50;
    g->fF30 = p->f54;
    g->fA0 = g->fF34 + g->fF2C + g->fF30;
    if (!(g->wF44 & 4))
        g->fA0 += g->fF2C;
    if (!(g->wF44 & 8))
        g->fA0 += g->fF30;
    if (g->wF44 & 4) {
        if (g->wF44 & 8)
            g->w0 |= 2;
    }
    g->wF44 &= ~0x30;
    F_68768();
}
