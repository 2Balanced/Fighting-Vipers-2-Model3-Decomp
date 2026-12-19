/* FUNC 0x6351C 0xE0 */
/* RODATA 0xB19D8 */
typedef struct {
    char pad0[0x54];
    int w54;                          /* 0x54 */
    char pad1[0x82 - 0x58];
    short s82;                        /* 0x82 */
    char pad2[0x88 - 0x84];
    unsigned short s88;               /* 0x88 */
    char pad3[0xAA - 0x8A];
    unsigned char bAA;                /* 0xAA */
} Obj;

typedef struct {
    char pad0[0x90];
    float f90;                        /* 0x90 */
    char pad1[0xB8 - 0x94];
    unsigned char bB8;                /* 0xB8 */
} Global14;

typedef struct {
    char pad0[0x6C];
    int w6C;                          /* 0x6C */
    char pad1[0x5FAC - 0x70];
    int w5FAC;                        /* 0x5FAC */
} Global15;

register Obj *cur asm("r12");
register Global14 *g asm("r14");
register Global15 *g2 asm("r15");

extern unsigned char F_6475C(void);
extern int F_62F50(int, int);

int F_6351C(int flags)
{
    float f;
    unsigned char v;

    if (!(flags & 0x8000))
        return flags;
    if (!(flags & 0x4000))
        return flags;
    if (flags & 0x21020)
        return flags;
    f = g->f90;
    if (f > 3.0)
        return flags;
    if (g->bB8 != 0xC && f > 2.4 && !(g2->w5FAC & 1) && !(g2->w6C & 8))
        return flags;
    v = F_6475C();
    if (v < cur->bAA)
        flags = F_62F50(flags, 9);
    else if (g->bB8 != 0xC) {
        flags &= ~0x8000;
        cur->w54 = flags;
        cur->s82 = cur->s88;
    }
    return flags;
}
