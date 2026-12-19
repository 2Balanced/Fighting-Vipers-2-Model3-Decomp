/* FUNC 0x63AA0 0x230 */
/* RODATA 0xB1A08 */
typedef struct Item Item;

typedef struct {
    Item **table;                  /* 0x0 */
    short s4;                      /* 0x4 */
    short n;                       /* 0x6 */
} Ent;                             /* 0x8 */

typedef struct {
    char pad0[0x60];
    int w60;                       /* 0x60 */
    char pad64[0x74 - 0x64];
    short s74;                     /* 0x74 */
    char pad76[0x7E - 0x76];
    short s7E;                     /* 0x7E */
    char pad80[0x84 - 0x80];
    short s84;                     /* 0x84 */
    char pad86[0x90 - 0x86];
    signed char b90;               /* 0x90 */
} Cur;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x6C - 4];
    int w6C;                       /* 0x6C */
    char pad70[0x90 - 0x70];
    float f90;                     /* 0x90 */
    char pad94[0xAC - 0x94];
    short sAC;                     /* 0xAC */
    char padAE[0xB8 - 0xAE];
    unsigned char bB8;             /* 0xB8 */
} G;

register Cur *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern int D_580E28;
extern const short D_B1982[];
extern Ent D_846F8[], D_84778[], D_847F8[], D_84878[], D_848F8[], D_84BF8[], D_84C78[];
extern void F_64548(void), F_62FB8(void);
extern void F_62F50(unsigned int a, unsigned int b);
extern void F_64504(short a, int b);
extern int F_64474(Item **table, int n);

void F_63AA0(unsigned int f)
{
    switch (cur->b90) {
    case 1:
        if ((cur->w60 & 1) && !(f & 1)) {
            F_64548();
            F_62FB8();
        } else if (f & 0x40) {
            F_62F50(f, 8);
        }
        break;
    case 0:
        if (f & 1)
            return;
        if (g->w6C & 8) {
            F_64504(D_B1982[D_580E28 & 7], 0);
            cur->b90++;
            cur->s7E = cur->s84;
        }
        if (cur->w60 & 1) {
            if (g->w6C & 4) {
                if (f & 0x40)
                    F_64474(D_84C78[g->bB8].table, D_84C78[g->bB8].n);
                else
                    F_64474(D_84BF8[g->bB8].table, D_84BF8[g->bB8].n);
            } else if (f & 0x20000) {
                if (g2->sAC > 10)
                    return;
                cur->s74 = 0x80;
                if (g->f90 > 2.0 && g->bB8 != 0xC)
                    F_64504(0x63, 0);
                else
                    F_64474(D_848F8[g->bB8].table, D_848F8[g->bB8].n);
            } else if ((g->w0 & 0x800000) && (f & 0x4000)) {
                F_64474(D_847F8[g->bB8].table, D_847F8[g->bB8].n);
            } else if (g->w0 & 0x20000000) {
                if (!(f & 0x800) && g->sAC > 0x13)
                    return;
                F_64474(D_84878[g->bB8].table, D_84878[g->bB8].n);
            } else if (f & 0x800) {
                F_62FB8();
                return;
            } else if (f & 0x4000) {
                F_64474(D_84778[g->bB8].table, D_84778[g->bB8].n);
            } else {
                F_64474(D_846F8[g->bB8].table, D_846F8[g->bB8].n);
            }
            cur->b90++;
            cur->s7E = cur->s84;
        }
        break;
    }
}
