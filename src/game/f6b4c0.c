/* FUNC 0x6B4C0 0x84 */
/* RODATA 0xB257A */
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
extern void mtx_push(void);
extern void mtx_load(char *);
extern void F_6B5C8(void);
extern void F_67B18(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* GRACE's chest without the upper armour in 17 shapes, by the step at 0x60A2, which F_6B5C8 moves
   up and down. */
const unsigned short D_B257A[] = {
    1453, 1457, 1455, 1461, 1459, 1465, 1463, 1468, 1467, 1469, 1464, 1466, 1460, 1462, 1456,
    1458, 1454,
};

void F_6B4C0(void)
{
    if (g->w & 4) {
        mtx_push();
        mtx_load(g->data);
        if (!(D_591D14 & 0x4000000))
            F_6B5C8();
        g->code = D_B257A[g->b60A2];
        F_67B18(0, g->b8 * 8, -1);
        pmg_draw_model(g->code);
        mtx_pop();
    }
}
