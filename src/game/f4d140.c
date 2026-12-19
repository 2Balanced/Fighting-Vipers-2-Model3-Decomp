/* FUNC 0x4D140 0x6C */
typedef struct {
    int flags;              /* 0x0 */
    char pad0[0x48];
    union {
        int all;            /* 0x4C */
        struct {
            short hi;       /* 0x4C */
            unsigned short lo;  /* 0x4E */
        } h;
    } u4C;
    char pad1[0xE];
    short s5E;              /* 0x5E */
    char pad2[0xC];
    int f6C;                /* 0x6C */
    char pad3[0x4A];
    unsigned char bBA;      /* 0xBA */
    char pad4[0x1A30 - 0xBB];
    short s1A30;            /* 0x1A30 */
} G;

register G *g asm("r14");

extern void F_42E38(int);

/* The first time (bBA clear): clears flag 0x08000000, calls F_42E38 with the
   low half of the word at 0x4C and sets bBA. Later, once s5E reaches s1A30:
   clears that word and the top bit of f6C. The word at 0x4C is cleared whole
   but read by halves, hence the union. */
void F_4D140(void)
{
    if (g->bBA == 0) {
        g->flags &= ~0x08000000;
        F_42E38(g->u4C.h.lo);
        g->bBA = 1;
    } else if (g->s5E >= g->s1A30) {
        g->u4C.all = 0;
        g->f6C &= 0x7FFFFFFF;
    }
}
