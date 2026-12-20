/* FUNC 0x6B544 0x84 */
/* RODATA 0xB259C */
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
extern void mtx_push(void);
extern void mtx_load(char *);
extern void F_6B5C8(void);
extern void F_67B18(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* JANE's chest without the upper armour in 17 shapes, by the step at 0x60A2, which F_6B5C8 moves
   up and down. */
const unsigned short D_B259C[] = {
    1471, 1475, 1473, 1479, 1477, 1483, 1481, 1486, 1484, 1485, 1480, 1482, 1476, 1478, 1472,
    1474, 1470, 0,
};

void F_6B544(void)
{
    if (g->wF44 & 4) {
        mtx_push();
        mtx_load(g->f6368);
        if (!(D_591D14 & 0x4000000))
            F_6B5C8();
        g->w60A0 = D_B259C[g->b60A2];
        F_67B18(0, (signed char)g->b8 << 3, -1);
        pmg_draw_model(g->w60A0);
        mtx_pop();
    }
}
