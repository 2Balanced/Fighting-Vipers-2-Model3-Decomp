/* FUNC 0x64120 0x1F0 */
/* RODATA 0xB1A28 */
typedef struct {
    char pad0[0x60];
    int w60;                       /* 0x60 */
    char pad64[0x90 - 0x64];
    signed char b90;               /* 0x90 */
    char pad91[3];
    signed char b94;               /* 0x94 */
} Obj;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x14 - 4];
    float f14;                     /* 0x14 */
    char pad18[0x90 - 0x18];
    float f90;                     /* 0x90 */
    char pad94[0xAC - 0x94];
    short sAC;                     /* 0xAC */
    char padAE[0xB4 - 0xAE];
    short sB4;                     /* 0xB4 */
    char padB6[0x1A50 - 0xB6];
    short s1A50, s1A52;            /* 0x1A50 */
    char pad1A54[0x1A75 - 0x1A54];
    unsigned char b1A75;           /* 0x1A75 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern int D_581428, D_580E28;
extern const short D_B1962[];
extern void F_62FB8(void), F_64548(void);
extern void F_64504(short, int);

void F_64120(int f)
{
    short n;
    int near;

    if (!(f & 0x800000)) {
        F_62FB8();
        F_64548();
        return;
    }
    switch (cur->b90) {
    case 0:
        if (cur->b94 > 0x10 || D_581428 > 2) {
            near = 0;
            if (g->sAC < g->s1A52 || (!(g->w0 & 0x10000000) && g->f14 < 1.4))
                near = 1;
            if (near && !(g->f90 > 2.4) && (f & 0x4000) && g2->b1A75 == 4) {
                if (g->sB4 > 0)
                    n = (D_580E28 & 1) ? 0x281 : 0x282;
                else
                    n = (D_580E28 & 1) ? 0x281 : 0x278;
            } else
                n = D_B1962[D_580E28 & 7];
        } else {
            if (g->sAC < 0x14 && g->s1A50 > g->sAC && (D_580E28 & 1)) {
                cur->b90 = 2;
                return;
            }
            n = D_B1962[D_580E28 & 7];
        }
        if (n != 0)
            F_64504(n, 0);
        cur->b90 = 1;
        break;
    case 1:
        if (cur->w60 & 1)
            F_62FB8();
    case 2:
        if (g->sAC <= g->s1A50 + 1) {
            F_64504(D_B1962[D_580E28 & 7], 0);
            cur->b90 = 1;
        }
        break;
    }
}
