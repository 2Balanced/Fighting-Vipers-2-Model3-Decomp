/* FUNC 0x6B544 0x84 */
typedef struct {
    char pad0[8];
    unsigned char b8;                  /* 0x8 */
    char pad1[0xF44 - 0x9];
    unsigned int wF44;                 /* 0xF44 */
    char pad2[0x60A0 - 0xF48];
    unsigned short w60A0;              /* 0x60A0 */
    unsigned char b60A2;               /* 0x60A2 */
    char pad3[0x6368 - 0x60A3];
    char f6368[4];                     /* 0x6368 */
} Globals;

register Globals *g asm("r14");

extern unsigned int D_591D14;
extern unsigned short D_B259C[];
extern void F_1FC0(void);
extern void F_2078(char *);
extern void F_6B5C8(void);
extern void F_67B18(int, int, int);
extern void F_6B3C(unsigned short);
extern void F_201C(void);

void F_6B544(void)
{
    if (g->wF44 & 4) {
        F_1FC0();
        F_2078(g->f6368);
        if (!(D_591D14 & 0x4000000))
            F_6B5C8();
        g->w60A0 = D_B259C[g->b60A2];
        F_67B18(0, (signed char)g->b8 << 3, -1);
        F_6B3C(g->w60A0);
        F_201C();
    }
}
