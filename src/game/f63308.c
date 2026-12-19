/* FUNC 0x63308 0x14C */
/* RODATA 0xB19C0 */
typedef struct {
    char pad0[0x80];
    short s80;                     /* 0x80 */
    char pad82[0x86 - 0x82];
    short s86;                     /* 0x86 */
    char pad88[0xA9 - 0x88];
    unsigned char bA9;             /* 0xA9 */
} Cur;

typedef struct {
    char pad0[0x6C];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    char pad74[0x90 - 0x74];
    float f90;                     /* 0x90 */
    char pad94[0x6057 - 0x94];
    unsigned char b6057;           /* 0x6057 */
} G;

register Cur *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern unsigned char D_58145C;
extern unsigned char F_6475C(void);
extern unsigned int F_62F50(unsigned int, unsigned int);

unsigned int F_63308(unsigned int a)
{
    float d, lim;
    short t = cur->s80;

    if (t != 0) {
        cur->s80 = t - 1;
        return a;
    }
    if (a & 0x40)
        return a;
    if (g->b6057 != 0)
        return a;
    if (g->w6C & 0x10000)
        return a;
    if (a & 0x400)
        return a;
    if ((a & 0x4000) && !(g2->w70 & 0x10000))
        return a;
    d = g->f90;
    if (D_58145C != 8) {
        if (d > 2.0)
            return a;
    } else {
        if ((a & 0x80) || (g2->w70 & 0x10000))
            lim = 1.8f;
        else
            lim = 1.5f;
        if (d > lim)
            return a;
    }
    if (F_6475C() > cur->bA9)
        cur->s80 = cur->s86 >> 2;
    else {
        cur->s80 = cur->s86;
        if (d > 1.6)
            a = F_62F50(a, 6);
        else
            a = F_62F50(a, 7);
    }
    return a;
}
