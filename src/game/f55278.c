/* FUNC 0x55278 0x108 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad0[0x1AE];
    unsigned short s1AE;           /* 0x1AE */
    char pad1B0[0xDBC - 0x1B0];
    Vec *pDBC;                     /* 0xDBC */
    char padDC0[0x5DA8 - 0xDC0];
    float f5DA8, f5DAC, f5DB0;     /* 0x5DA8 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float D_274FF0;
extern float rsqrt_fast(float);
extern void mtx_push(void), mtx_identity(void), mtx_pop(void);
extern void mtx_turn_y(short);
extern void mtx_vec_to(Vec *, float, float, float);

void F_55278(void)
{
    Vec v;
    Vec *p, *a, *b;
    float dx, dy, dz, k;

    p = g->pDBC;
    a = &p[2];
    p = g2->pDBC;
    b = &p[2];
    dx = b->x - a->x;
    dy = b->y - a->y;
    dz = b->z - a->z;
    k = rsqrt_fast(dx * dx + dy * dy + dz * dz);
    dx *= k;
    dy *= k;
    dz *= k;
    mtx_push();
    mtx_identity();
    mtx_turn_y(g->s1AE);
    mtx_vec_to(&v, dx, dy, dz);
    mtx_pop();
    g->f5DA8 = v.x;
    g->f5DAC = v.y;
    g->f5DB0 = v.z;
}

void F_55350(void)
{
    g->f5DA8 *= D_274FF0;
    g->f5DAC *= D_274FF0;
    g->f5DB0 *= D_274FF0;
}
