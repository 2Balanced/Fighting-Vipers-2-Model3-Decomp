/* FUNC 0x6B4C0 0x84 */
typedef struct {
    char pad0[8];
    signed char b8;                    /* 0x8 */
    char pad1[0xF44 - 0x9];
    unsigned int w;                    /* 0xF44 */
    char pad2[0x60A0 - 0xF48];
    unsigned short code;               /* 0x60A0 */
    unsigned char b60A2;               /* 0x60A2 */
    char pad3[0x6368 - 0x60A3];
    char data[1];                      /* 0x6368 */
} Globals;

register Globals *g asm("r14");

extern unsigned int D_591D14;
extern unsigned short D_B257A[];
extern void F_1FC0(void);
extern void F_2078(char *);
extern void F_6B5C8(void);
extern void F_67B18(int, int, int);
extern void F_6B3C(unsigned short);
extern void F_201C(void);

void F_6B4C0(void)
{
    if (g->w & 4) {
        F_1FC0();
        F_2078(g->data);
        if (!(D_591D14 & 0x4000000))
            F_6B5C8();
        g->code = D_B257A[g->b60A2];
        F_67B18(0, g->b8 * 8, -1);
        F_6B3C(g->code);
        F_201C();
    }
}
