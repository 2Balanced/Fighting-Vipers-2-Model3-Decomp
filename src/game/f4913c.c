/* FUNC 0x4913C 0xB4 */
/* RODATA 0xA1B18 */
typedef struct {
    char pad0[0x58];
    float f58;                     /* 0x58 */
    char pad5C[0x5E - 0x5C];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0x19E0 - 0x70];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A28 - 0x19E4];
    short s1A28;                   /* 0x1A28 */
} Globals;

register Globals *g asm("r14");

extern void F_42E38(unsigned short);

void F_4913C(unsigned short n)
{
    short was28, d;

    d = g->s5E;
    was28 = g->s1A28;
    d = was28 - d + 2;
    if (g->w19E0 & 0x800000) {
        F_42E38(n);
    } else {
        g->w6C |= 0x4000000;
        F_42E38(n);
        g->s5E = g->s1A28 * d / was28;
        g->f58 = g->s5E;
    }
}
