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
extern float F_2E64(float);
extern void F_1FC0(void), F_213C(void), F_201C(void);
extern void F_81F4(short);
extern void F_8DA4(Vec *, float, float, float);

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
    k = F_2E64(dx * dx + dy * dy + dz * dz);
    dx *= k;
    dy *= k;
    dz *= k;
    F_1FC0();
    F_213C();
    F_81F4(g->s1AE);
    F_8DA4(&v, dx, dy, dz);
    F_201C();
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
