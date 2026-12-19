/* FUNC 0x507F0 0x78 */
/* RODATA 0xA2378 */
typedef struct {
    float f0;                        /* 0x0 */
    char pad0[0x6 - 0x4];
    unsigned short f6;               /* 0x6 */
    unsigned short f8;               /* 0x8 */
    unsigned short fA;               /* 0xA */
} ArgType;

typedef struct {
    char pad0[0x58];
    float f58;                       /* 0x58 */
    unsigned short f5C;              /* 0x5C */
    unsigned short f5E;              /* 0x5E */
    char pad1[0x1A28 - 0x60];
    unsigned short f1A28;            /* 0x1A28 */
    char pad2[0x5FAC - 0x1A2A];
    int f5FAC;                       /* 0x5FAC */
} GlobalType;

register GlobalType *g asm("r14");
extern void F_431F4(unsigned short);
extern void F_53384(unsigned short);
extern void F_53A8C(void);
extern void F_41444(void);
extern void F_53484(void);

void F_507F0(ArgType *arg)
{
    arg->f8 = arg->fA;
    g->f5C = arg->f6;
    g->f1A28 = arg->f8;
    arg->f0 = 1.0f;
    g->f58 = 1.0f;
    g->f5E = 1;
    F_431F4(g->f5C);
    F_53384(g->f5C);
    if (g->f5FAC & 0x20)
        F_53A8C();
    F_41444();
    F_53484();
}
