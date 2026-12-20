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

extern void mtx_push(void);
extern void mtx_load(void *);
extern void F_67B18(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

void F_6B1B4(void)
{
    char buf[0x20];

    mtx_push();
    mtx_load(&g->blk65A8);
    if (g->c60A3 == 0) {
        F_67B18(0, g->b8 * 8, -1);
        pmg_draw_model(g->w60A0);
    }
    mtx_pop();
}
