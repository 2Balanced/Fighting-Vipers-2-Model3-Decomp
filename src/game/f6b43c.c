/* FUNC 0x6B43C 0x84 */
typedef struct {
    char pad0[8];
    signed char b8;                       /* 0x8 */
    char pad9[0xF44 - 0x9];
    int wF44;                             /* 0xF44 */
    char padF48[0x60A0 - 0xF48];
    unsigned short w60A0;                 /* 0x60A0 */
    unsigned char b60A2;                  /* 0x60A2 */
    char pad60A3[0x6368 - 0x60A3];
    float m[12];                          /* 0x6368 */
} Globals;

register Globals *g asm("r14");

extern unsigned int D_591D14;
extern unsigned short D_B2558[];
extern void F_1FC0(void);
extern void F_2078(float *);
extern void F_6B5C8(void);
extern void F_67B18(int, int, int);
extern void F_6B3C(unsigned short);
extern void F_201C(void);

void F_6B43C(void)
{
    if (g->wF44 & 4) {
        F_1FC0();
        F_2078(g->m);
        if (!(D_591D14 & 0x4000000))
            F_6B5C8();
        g->w60A0 = D_B2558[g->b60A2];
        F_67B18(0, g->b8 << 3, -1);
        F_6B3C(g->w60A0);
        F_201C();
    }
}
