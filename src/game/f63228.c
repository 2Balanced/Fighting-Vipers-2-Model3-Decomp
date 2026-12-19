/* FUNC 0x63228 0xE0 */
/* RODATA 0xB19B0 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x6C - 0x4];
    unsigned int w6C;              /* 0x6C */
    char pad70[0x90 - 0x70];
    float f90;                     /* 0x90 */
    char pad94[0xB8 - 0x94];
    unsigned char bB8;             /* 0xB8 */
} Global;

typedef struct {
    char pad0[0x7E];
    short h7E;                     /* 0x7E */
    char pad80[0x84 - 0x80];
    short h84;                     /* 0x84 */
    char pad86[0xA8 - 0x86];
    unsigned char bA8;             /* 0xA8 */
} Obj;

register Obj *cur asm("r12");
register Global *g asm("r14");
register Global *g2 asm("r15");

extern unsigned char F_6475C(void);
extern int F_62F50(int, int);

int F_63228(int a)
{
    short t;
    float v;
    unsigned int m;

    t = cur->h7E;
    v = g->f90;
    m = g2->w6C;
    if (t != 0) {
        cur->h7E = t - 1;
        return a;
    }
    if ((m & 0x18000) == 0x18000) {
        if (g->f90 > 1.6)
            return a;
    } else {
        if (v > 2.4)
            return a;
    }
    if (g->w6C & 0x10000)
        return a;
    if (g->bB8 == 12 && (g->w0 & 0x20000000))
        return a;
    if (F_6475C() < cur->bA8)
        a = F_62F50(a, 5);
    else
        cur->h7E = cur->h84 >> 2;
    return a;
}
