/* FUNC 0x53484 0x608 */
/* RODATA 0xA2520 */
typedef struct {
    float x, y, f8;
} Obj;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[8];
    unsigned short hC;             /* 0xC */
    char padE[2];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0x58 - 0x1C];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C, w70;                  /* 0x6C */
    char pad74[0x94 - 0x74];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0x19E0 - 0xA0];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A28 - 0x19E4];
    short s1A28;                   /* 0x1A28 */
    char pad1A2A[0x1A30 - 0x1A2A];
    short s1A30;                   /* 0x1A30 */
    char pad1A32[0x2374 - 0x1A32];
    int w2374, w2378;              /* 0x2374 */
    char pad237C[0x2388 - 0x237C];
    float f2388, f238C;            /* 0x2388 */
    char pad2390[0x5D50 - 0x2390];
    unsigned char b5D50;           /* 0x5D50 */
    char pad5D51[0x5D78 - 0x5D51];
    Obj o5D78, o5D84, o5D90, o5D9C, o5DA8;  /* 0x5D78 */
    unsigned char b5DB4, b5DB5, b5DB6, b5DB7, b5DB8, b5DB9;  /* 0x5DB4 */
    char pad5DBA[0x5FAC - 0x5DBA];
    int w5FAC;                     /* 0x5FAC */
    char pad5FB0[0x6338 - 0x5FB0];
    float m6338[28][12];           /* 0x6338 */
    float m6878[28][12];           /* 0x6878 */
} Player;

typedef float Mat[12];

register Player *g asm("r14");

typedef struct { float x, y; } Vec2;

extern unsigned char D_580F00, D_58FDA3, D_58FDA8, D_58FDAC, D_58FDAD, D_58FDAE, D_58FDAF;
extern int D_58FD4C, D_58FD50, D_591D14;
extern int D_AB414[];
extern Vec2 D_58172C;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void), F_6B988(void), F_6B9F0(void), F_54BBC(void), F_54B70(void), F_53AD0(void);
extern int F_5484C(int, int);
extern void F_554C8(Obj *, int, unsigned char *);
extern void F_52B08(int, int);
extern void F_50DBC(int, int, float);
extern void F_55408(int), F_54544(int), F_51EC0(int, int);
extern void copy_word_block(void *, void *, int);
extern void rotate_2d_to_scratch(float, float, int);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(short);
extern void mtx_mul(void *), mtx_store(void *);

void F_53484(void)
{
    int f = g->w0;
    int m, q, i;
    float dt, t, x, y, z;
    Mat *a, *c;

    mtx_push();
    t = g->f58;
    dt = g->s5E == 1 ? 0.0f : -0.5f;
    if (!(f & 0x60)) {
        if (!(g->w6C & 0x400000) || (g->o5D9C.f8 == 0.0 && g->o5D90.f8 == 0.0) || (g->o5D84.f8 == 0.0 && g->o5D78.f8 == 0.0)) {
            short a = g->s1A28;
            short b = g->s5E;
            short c = g->s1A30;
            short lim = b + 8;

            if (a < lim || b > c) {
                int n = g->w19E0;
                int k = 0;

                if (a < lim)
                    g->b5D50 = D_58FDAE;
                else
                    g->b5D50 = a - b;
                if (((f & 0x2000000) && !(n & 0x400)) || (!(f & 0x2000000) && (n & 0x400)))
                    k = 1;
                f = F_5484C(f, k);
            }
        }
    }
    if (g->w70 & 0x8000000)
        q = g->w2374;
    else
        q = (int)D_AB414;
    m = g->w6C;
    if (!(D_580F00 & 1)) {
        if (((D_58FD4C & 0x3000000) && !(D_58FD50 & 0x2000)) || ((D_58FD4C & 0x30000000) && (D_58FD50 & 0x200000)) || (D_58FD4C & 0xC00)) {
            if (!(f & 0x2000000)) {
                F_554C8(&g->o5D9C, 0x7F0, &g->b5DB8);
                F_554C8(&g->o5D90, 0x3F800, &g->b5DB7);
            } else {
                F_554C8(&g->o5D90, 0x7F0, &g->b5DB7);
                F_554C8(&g->o5D9C, 0x3F800, &g->b5DB8);
            }
        }
    }
    F_52B08(g->w2378, 0);
    F_50DBC(g->w2378, q, t * (1.0 / 30.0));
    if (!(D_580F00 & 1)) {
        if (!(m & 0xA0837000) && ((D_58FD4C & 0xC00) || ((D_58FD4C & 0x3000000) && (D_58FD50 & 0x780000))))
            f |= 0x400;
        else
            f &= ~0x400;
        F_55408(g->w2378);
    }
    if (f & 0x2000000)
        F_54544(g->w2378);
    F_51EC0(g->w2378, g->w2374);
    F_6B988();
    F_6B9F0();
    if ((D_58FDA3 != 0 && (D_58FD4C & 0x3000000) && (D_58FD50 & 0x20000)) || (g->w6C & 0x10000) || D_58FDAC != 0 || (D_580F00 & 0x10))
        f &= ~0x60;
    if (!(D_591D14 & 0x4000000) && (f & 0x20) && (!(D_58FD4C & 0x3000000) || !(D_58FD50 & 0x18000)))
        F_54BBC();
    if (D_58FDA8 != 0 || (f & 0x60)) {
        F_52B08(g->w2378, 1);
        F_50DBC(g->w2378, q, (t + dt) * (1.0 / 30.0));
        if (f & 0x2000000)
            F_54544(g->w2378);
        F_51EC0(g->w2378, g->w2374);
    } else
        copy_word_block(g->m6878, g->m6338, 0x150);
    mtx_identity();
    x = g->f10;
    y = g->f14;
    z = g->f18;
    if (f & 0x20000000) {
        float h = g->m6338[0][10];

        rotate_2d_to_scratch(g->m6338[0][9], g->m6338[0][11], g->hC);
        x -= D_58172C.x;
        y -= h;
        z -= D_58172C.y;
    }
    mtx_translate(x, y, z);
    mtx_turn_y(-g->hC);
    for (i = 0, a = g->m6338, c = g->m6878; i < 28; i++, a++, c++) {
        mtx_push();
        mtx_mul(*a);
        mtx_store(*a);
        if (!(f & 0x60)) {
            mtx_pop();
            mtx_push();
            mtx_mul(*c);
        }
        mtx_store(*c);
        mtx_pop();
    }
    mtx_pop();
    g->f94 = g->m6338[0][9];
    g->f98 = g->m6338[0][10];
    g->f9C = g->m6338[0][11];
    if (g->w5FAC & 0x20)
        F_53AD0();
    if (!(D_591D14 & 0x4000000)) {
        if (f & 0x40) {
            F_54B70();
            g->f2388 += 1.0 / D_58FDAD;
            if (g->f2388 >= 1.01)
                f &= ~0x40;
        }
        if (f & 0x20) {
            g->f238C += 1.0 / g->b5D50;
            if (g->f238C >= 1.01)
                f &= ~0x20;
        }
        if (D_58FDAF != 0)
            D_58FDAF--;
    }
    g->w0 = f;
}
