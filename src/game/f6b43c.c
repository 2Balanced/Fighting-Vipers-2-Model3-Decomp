/* FUNC 0x6B43C 0x84 */
/* RODATA 0xB2558 */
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
extern void mtx_push(void);
extern void mtx_load(float *);
extern void F_6B5C8(void);
extern void F_67B18(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* HONEY's chest without the upper armour in 17 shapes, by the step at 0x60A2, which F_6B5C8 moves
   up and down. */
const unsigned short D_B2558[] = {
    1319, 1323, 1321, 1327, 1325, 1332, 1329, 1337, 1333, 1336, 1328, 1331, 1324, 1326, 1320,
    1322, 1318,
};

void F_6B43C(void)
{
    if (g->wF44 & 4) {
        mtx_push();
        mtx_load(g->m);
        if (!(D_591D14 & 0x4000000))
            F_6B5C8();
        g->w60A0 = D_B2558[g->b60A2];
        F_67B18(0, g->b8 << 3, -1);
        pmg_draw_model(g->w60A0);
        mtx_pop();
    }
}
