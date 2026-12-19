/* FUNC 0x63454 0xC8 */
typedef struct {
    char pad0[0x4C];
    unsigned char b4C;       /* 0x4C */
    char pad1[0x5E - 0x4D];
    short s5E;               /* 0x5E */
    char pad2[0x19E0 - 0x60];
    int w19E0;               /* 0x19E0 */
    char pad3[0x1A2C - 0x19E4];
    short s1A2C;             /* 0x1A2C */
} Global;

typedef struct {
    char pad0[0x94];
    signed char b94;         /* 0x94 */
    char pad1[0xAD - 0x95];
    unsigned char bAD;       /* 0xAD */
} Obj;

register Global *g asm("r14");
register Global *g2 asm("r15");
register Obj *cur asm("r12");

extern unsigned char F_6475C(void);
extern int F_62F50(int, int);

int F_63454(int flags)
{
    unsigned char v;
    short v1, v2;

    v = F_6475C();
    if (v >= cur->bAD)
        return flags;
    if (!(g->w19E0 & 0x800000))
        return flags;
    if (g2->w19E0 & 0x800000) {
        v1 = (short)(g->s1A2C - g->s5E);
        v2 = (short)(g2->s1A2C - g2->s5E);
        if (v1 > 0 && v2 > 0 && v1 > v2)
            flags = F_62F50(flags, 8);
    } else {
        if (g2->b4C == 0x2B && cur->b94 > 0x14)
            flags = F_62F50(flags, 8);
    }
    return flags;
}
