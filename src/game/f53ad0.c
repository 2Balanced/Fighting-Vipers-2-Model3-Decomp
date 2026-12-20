/* FUNC 0x53AD0 0x194 */
/* RODATA 0xA2550 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xC - 4];
    unsigned short hC;             /* 0xC */
    char padE[2];
    float x, y, z;                 /* 0x10 */
    char pad1C[0x58 - 0x1C];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x2374 - 0x60];
    void *p2374;                   /* 0x2374 */
    char pad2378[4];
    void *p237C;                   /* 0x237C */
    char pad2380[0x67B8 - 0x2380];
    float m67B8[2][12];            /* 0x67B8 */
    char pad6818[0x6CF8 - 0x6818];
    float m6CF8[2][12];            /* 0x6CF8 */
} Player;

register Player *g asm("r14");

extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void F_52CF4(void *, int);
extern void F_51B08(void *, void *, float);
extern void F_5464C(void *);
extern void F_52948(void *, void *);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(int);
extern void mtx_mul(float *), mtx_store(float *);

void F_53AD0(void)
{
    float t, d;
    int f;
    int i;
    float (*a)[12];
    float (*b)[12];

    mtx_push();
    d = 0;
    f = g->w0;
    t = g->f58;
    if (g->s5E != 1)
        d = -0.5f;
    F_52CF4(g->p237C, 1);
    F_51B08(g->p237C, g->p2374, (t + d) * (1.0 / 30.0));
    if (f & 0x2000000)
        F_5464C(g->p237C);
    F_52948(g->p237C, g->p2374);
    F_52CF4(g->p237C, 0);
    F_51B08(g->p237C, g->p2374, t * (1.0 / 30.0));
    if (f & 0x2000000)
        F_5464C(g->p237C);
    F_52948(g->p237C, g->p2374);
    mtx_identity();
    mtx_translate(g->x, g->y, g->z);
    mtx_turn_y(-g->hC);
    a = g->m67B8;
    b = g->m6CF8;
    for (i = 0; i < 2; i++, a++, b++) {
        mtx_push();
        mtx_mul(*a);
        mtx_store(*a);
        mtx_pop();
        mtx_push();
        mtx_mul(*b);
        mtx_store(*b);
        mtx_pop();
    }
    mtx_pop();
}
