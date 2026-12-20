/* FUNC 0x6B6D4 0x2B4 */
/* RODATA 0xB25E0 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    short s0, s2, s4, s6, s8, sA, sC, sE;  /* 0x0 */
    unsigned char b10;             /* 0x10 */
    signed char b11;
    unsigned char b12, b13;
    unsigned short h14, h16, h18;  /* 0x14 */
    unsigned short h1A, h1C, h1E;  /* 0x1A */
    float f20, f24, f28;           /* 0x20 */
} Part;                            /* 0x2C */

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0x5FAC - 0xB9];
    unsigned int w5FAC;            /* 0x5FAC */
    float *w5FB0, *w5FB4;          /* 0x5FB0 */
    char pad5FB8[0x604E - 0x5FB8];
    unsigned char b604E;           /* 0x604E */
    char pad604F[0x6338 - 0x604F];
    float m6338[56][12];           /* 0x6338 */
    float m6DB8[12], m6DE8[12];    /* 0x6DB8 */
} G;

typedef struct {
    char pad0[0x6E];
    unsigned char b6E;             /* 0x6E */
} Stage;

register G *g asm("r14");

extern float D_5819BC[];
extern Stage *D_58FD90;
extern void mtx_load(float *);
extern void mtx_store(float *);
extern void mtx_mul(void *);
extern void mtx_translate(float, float, float);
extern void mtx_turn_z(unsigned short), mtx_turn_y(unsigned short), mtx_turn_x(unsigned short);
extern void F_67B18(int, int, int);
extern void pmg_draw_model(int);
extern void mtx_get_pos(Vec *);
extern float F_44860(float, float);

void F_6B6D4(Part *a, Part *b)
{
    Vec v;
    int n;

    if (g->w5FAC & 1) {
        if (b->b12 == 1)
            mtx_load(g->w5FB0);
        else
            mtx_load(g->w5FB4);
        if (b->b10 != 0)
            mtx_translate(b->f20, b->f24, b->f28);
        if (g->bB8 == 7 && (g->w0 & 0x2000000))
            mtx_translate(0.0f, 0.0f, 0.22f);
        mtx_turn_z(b->h1E);
        mtx_turn_y(b->h1C);
        mtx_turn_x(b->h1A);
        mtx_store(D_5819BC);
        F_67B18(0, g->b8 * 8, -1);
        if (g->w5FAC & 0x20)
            pmg_draw_model(b->s6);
        else
            pmg_draw_model(b->s4);
        if (D_58FD90->b6E != 0) {
            mtx_load(g->m6DB8);
            mtx_mul(D_5819BC);
            mtx_get_pos(&v);
            if (F_44860(v.x, v.z) < 0.0 || g->b604E != 0) {
                mtx_load(g->m6DE8);
                mtx_mul(D_5819BC);
            }
            if (g->w5FAC & 0x20)
                n = b->sE;
            else
                n = b->sC;
            if (n > 0)
                pmg_draw_model(n);
        }
    } else if (b->b11 >= 0) {
        float (*m)[12] = g->m6338;

        mtx_load(m[b->b11]);
        if (b->b10 != 0) {
            mtx_translate(a->f20, a->f24, a->f28);
            mtx_turn_z(a->h18);
            mtx_turn_y(a->h16);
            mtx_turn_x(a->h14);
        }
        mtx_translate(b->f20, b->f24, b->f28);
        mtx_turn_z(b->h18);
        mtx_turn_y(b->h16);
        mtx_turn_x(b->h14);
        mtx_store(D_5819BC);
        F_67B18(0, g->b8 * 8, -1);
        pmg_draw_model(b->s2);
        if (D_58FD90->b6E != 0) {
            mtx_load(g->m6DB8);
            mtx_mul(D_5819BC);
            mtx_get_pos(&v);
            if (F_44860(v.x, v.z) < 0.0 || g->b604E != 0) {
                mtx_load(g->m6DE8);
                mtx_mul(D_5819BC);
            }
            n = b->sA;
            if (n > 0)
                pmg_draw_model(n);
        }
    }
}
