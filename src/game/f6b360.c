/* FUNC 0x6B360 0xDC */
/* RODATA 0xB2520 */
typedef struct {
    unsigned short a;                 /* 0x0 */
    unsigned short b;                 /* 0x2 */
    unsigned int c;                   /* 0x4 */
} Entry;

typedef struct {
    char pad0[8];
    signed char b8;                   /* 0x8 */
    char pad9[0x5C - 0x9];
    unsigned short w5C;               /* 0x5C */
    short s5E;                        /* 0x5E */
    char pad60[0xF44 - 0x60];
    int wF44;                         /* 0xF44 */
    char padF48[0x60A0 - 0xF48];
    unsigned short w60A0;             /* 0x60A0 */
    char pad60A2[0x60A3 - 0x60A2];
    unsigned char b60A3;              /* 0x60A3 */
    char pad60A4[0x6368 - 0x60A4];
    float m[12];                      /* 0x6368 */
} Globals;

register Globals *g asm("r14");

extern void mtx_push(void);
extern void mtx_load(float *);
extern void F_67B18(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* Seven pairs of models, with the upper armour and without it, and the frame of motion 0x942 from
   which on each is shown. The first one that fits is taken. Nothing calls the function. */
const Entry D_B2520[] = {
    {4842, 4843, 56},
    {4840, 4841, 48},
    {4846, 4847, 40},
    {4844, 4845, 16},
    {4846, 4847, 14},
    {4840, 4841, 10},
    {4842, 4843},
};

void F_6B360(void)
{
    unsigned char i, idx = 0;

    if (g->b60A3 == 0) {
        if (g->w5C == 0x942) {
            for (i = 0; i < 7; i++) {
                if (D_B2520[i].c <= g->s5E) {
                    idx = i;
                    i = 7;
                }
            }
        }
        g->w60A0 = (g->wF44 & 4) ? D_B2520[idx].b : D_B2520[idx].a;
        mtx_push();
        mtx_load(g->m);
        F_67B18(0, g->b8 << 3, -1);
        pmg_draw_model(g->w60A0);
        mtx_pop();
    }
}
