/* FUNC 0x41444 0x2A0 */
/* RODATA 0xA1530 */
typedef struct {
    float x, z;
} Vec2;

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[0xC - 4];
    unsigned short hC;             /* 0xC */
    char padE[2];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0x58 - 0x1C];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    unsigned int w6C;              /* 0x6C */
    unsigned int w70;              /* 0x70 */
    char pad74[0x94 - 0x74];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xBB - 0xA0];
    unsigned char bBB;             /* 0xBB */
    char padBC[0x128 - 0xBC];
    int w128, w12C;                /* 0x128 */
    char pad130[0xEF8 - 0x130];
    unsigned short hEF8;           /* 0xEF8 */
    char padEFA[0x19E0 - 0xEFA];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A28 - 0x19E4];
    short s1A28;                   /* 0x1A28 */
    unsigned short h1A2A;          /* 0x1A2A */
    short s1A2C, s1A2E, s1A30;     /* 0x1A2C */
    char pad1A32[0x1A42 - 0x1A32];
    short s1A42;                   /* 0x1A42 */
    char pad1A44[0x2338 - 0x1A44];
    int w2338;                     /* 0x2338 */
    char pad233C[0x2352 - 0x233C];
    short s2352;                   /* 0x2352 */
    char pad2354[0x2378 - 0x2354];
    void *p2378;                   /* 0x2378 */
    char pad237C[0x5E04 - 0x237C];
    int w5E04;                     /* 0x5E04 */
    char pad5E08[0x61E8 - 0x5E08];
    float f61E8, f61EC, f61F0;     /* 0x61E8 */
} G;

register G *g asm("r14");

extern unsigned int D_58FD4C, D_58FD50;

extern void F_42E38(unsigned short);
extern void F_53D58(void *, float);
extern void F_416E4(short);
extern void rotate_2d_to(float, float, unsigned short, Vec2 *);

void F_41444(void)
{
    Vec2 v;
    unsigned int f, h;
    int m;
    short t;
    unsigned char st;
    float x, z;

    if (g->s5E > g->s1A28) {
        unsigned short n = g->h1A2A;

        if (n == 0) {
            g->w6C &= 0x7FFFFFFF;
            g->w6C &= ~0x80000;
            return;
        }
        if (n == 0x7FFF) {
            g->s5E = 1;
            g->w128 = g->w12C;
            g->f58 = 1.0f;
        } else {
            g->w2338 = 0;
            F_42E38(n);
        }
    }
    F_53D58(g->p2378, g->f58 * (1.0 / 30.0));
    st = g->bBB;
    f = g->w6C;
    t = g->s5E;
    switch (st) {
    case 1:
        if (t < g->s1A2C)
            break;
        f &= ~0x40000000;
        g->bBB = ++st;
    case 2:
        if (t < g->s1A2E)
            break;
        if (f & 0x2000)
            f &= ~0x800000;
        else
            f &= ~0x808000;
        f |= 0x20000000;
        g->bBB = ++st;
        g->w5E04 = 0;
        g->s2352 = 0;
    case 3:
        if ((f & 0x8080000) && g->s1A42 > 0) {
            if (t >= g->s1A42)
                f &= 0x7FFFFFFF;
        }
        {
            int e = g->s1A30;

            if (e != -1 && t >= e) {
                g->bBB = ++st;
                f &= ~0x80080000;
                g->w70 &= ~0x4000;
            }
        }
        break;
    case 0:
    case 4:
        break;
    }
    g->w6C = f;
    F_416E4(t);
    h = g->w6C;
    m = g->w19E0;
    if (h & 0x800) {
        h &= ~0x800;
        if ((D_58FD4C & 0xC0000) == 0 && (D_58FD50 & 0x18000) == 0) {
            g->hC ^= 0x8000;
            g->hEF8 = g->hC;
        }
    }
    if (m & 0x1000000)
        h |= 0x4000000;
    if (h & 0x1000000) {
        rotate_2d_to(g->f61E8, g->f61F0, g->hC, &v);
        x = g->f94 - v.x;
        z = g->f9C - v.z;
        h &= ~0x1000000;
        g->f10 = x;
        g->f18 = z;
    }
    if (g->w0 & 0x80000) {
        h |= 0x80000000;
        g->w0 &= ~0x80000;
    }
    g->w6C = h;
}
