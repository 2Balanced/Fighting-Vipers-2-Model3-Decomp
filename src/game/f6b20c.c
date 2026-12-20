/* FUNC 0x6B20C 0x154 */
/* RODATA 0xB25C0 */
typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0x5C - 9];
    unsigned short s5C;            /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0xF44 - 0x60];
    int wF44;                      /* 0xF44 */
    char padF48[0x60A0 - 0xF48];
    unsigned short s60A0;          /* 0x60A0 */
    char pad60A2;
    unsigned char b60A3;           /* 0x60A3 */
    char pad60A4[0x6368 - 0x60A4];
    float f6368[12];               /* 0x6368 */
} G;

register G *g asm("r14");

extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_turn_y(short), mtx_turn_x(short);
extern void F_67B18(int, int, int);
extern void pmg_draw_model(int);
extern void mtx_translate(float, float, float);

void F_6B20C(void)
{
    short a = -0x4000;
    int b = -0x1000;
    int c;
    short n;

    if (g->b60A3 == 0) {
        if (g->wF44 & 4) {
            g->s60A0 = 0x553;
            c = 0x550;
        } else {
            g->s60A0 = 0x552;
            c = 0x551;
        }
        if (g->s5C == 0xB64) {
            n = g->s5E;
            if (n <= 0x1F)
                a += n * 0x1400;
            else if (n <= 0x2F)
                a = 0x4000;
            else
                a -= (n - 0x30) * 0xC00;
        } else
            a = -0x4000;
        mtx_push();
        mtx_load(g->f6368);
        mtx_turn_y(0x4000);
        mtx_turn_x(0x4000);
        F_67B18(0, g->b8 << 3, -1);
        pmg_draw_model(g->s60A0);
        mtx_translate(0.0f, 0.17f, -0.22f);
        mtx_turn_x(b);
        mtx_turn_y(a);
        F_67B18(0, g->b8 << 3, -1);
        pmg_draw_model(c);
        mtx_pop();
    }
}
