/* FUNC 0x6B1B4 0x58 */
typedef struct {
    char pad0[8];
    signed char b8;                  /* 0x8 */
    char pad1[0x60A0 - 0x9];
    unsigned short w60A0;            /* 0x60A0 */
    char pad2[1];
    unsigned char c60A3;             /* 0x60A3 */
    char pad3[0x65A8 - 0x60A4];
    char blk65A8;                    /* 0x65A8 */
} Globals;

register Globals *g asm("r14");

extern void F_1FC0(void);
extern void F_2078(void *);
extern void F_67B18(int, int, int);
extern void F_6B3C(unsigned short);
extern void F_201C(void);

void F_6B1B4(void)
{
    char buf[0x20];

    F_1FC0();
    F_2078(&g->blk65A8);
    if (g->c60A3 == 0) {
        F_67B18(0, g->b8 * 8, -1);
        F_6B3C(g->w60A0);
    }
    F_201C();
}
