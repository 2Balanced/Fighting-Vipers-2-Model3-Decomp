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

extern void F_1FC0(void), F_201C(void), F_213C(void);
extern void F_52CF4(void *, int);
extern void F_51B08(void *, void *, float);
extern void F_5464C(void *);
extern void F_52948(void *, void *);
extern void F_2610(float, float, float);
extern void F_81F4(int);
extern void F_21C0(float *), F_20D4(float *);

void F_53AD0(void)
{
    float t, d;
    int f;
    int i;
    float (*a)[12];
    float (*b)[12];

    F_1FC0();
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
    F_213C();
    F_2610(g->x, g->y, g->z);
    F_81F4(-g->hC);
    a = g->m67B8;
    b = g->m6CF8;
    for (i = 0; i < 2; i++, a++, b++) {
        F_1FC0();
        F_21C0(*a);
        F_20D4(*a);
        F_201C();
        F_1FC0();
        F_21C0(*b);
        F_20D4(*b);
        F_201C();
    }
    F_201C();
}
