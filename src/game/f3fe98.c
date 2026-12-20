/* FUNC 0x3FE98 0x29C */
/* RODATA 0xA14F8 */
typedef struct {
    short h0, h2;                  /* 0x0 */
    char pad4[0x13 - 4];
    unsigned char b13;             /* 0x13 */
    char pad14[0x2C - 0x14];
} Rec;                             /* 0x2C */

typedef struct {
    char pad0[0x30];
    Rec *recs;                     /* 0x30 */
    char pad34[0x3C - 0x34];
    int w3C;                       /* 0x3C */
    unsigned short *w40;           /* 0x40 */
    int w44;                       /* 0x44 */
    float f48;                     /* 0x48 */
    char pad4C[0x58 - 0x4C];
    float f58, f5C;                /* 0x58 */
    unsigned short h60;            /* 0x60 */
    char pad62[0x67 - 0x62];
    unsigned char b67[4];          /* 0x67 */
    unsigned char b6B[3];          /* 0x6B */
    unsigned short h6E;            /* 0x6E */
    char pad70[2];
    unsigned char b72;             /* 0x72 */
} Chara;

typedef struct Node Node;

typedef struct {
    unsigned int w0;               /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0x14 - 9];
    float f14;                     /* 0x14 */
    char pad18[0x88 - 0x18];
    Chara *p88;                    /* 0x88 */
    unsigned short *p8C;           /* 0x8C */
    char pad90[0xA8 - 0x90];
    float fA8;                     /* 0xA8 */
    char padAC[0xB8 - 0xAC];
    unsigned char bB8, bB9;        /* 0xB8 */
    char padBA[0x15C - 0xBA];
    float f15C, f160, f164, f168, f16C; /* 0x15C */
    char pad170[0x1AC - 0x170];
    short s1AC;                    /* 0x1AC */
    char pad1AE[0x1B4 - 0x1AE];
    float f1B4;                    /* 0x1B4 */
    char pad1B8[0xDD4 - 0x1B8];
    int wDD4;                      /* 0xDD4 */
    char padDD8[0xEA0 - 0xDD8];
    int wEA0, wEA4;                /* 0xEA0 */
    char padEA8[0x2374 - 0xEA8];
    int w2374;                     /* 0x2374 */
    Node *p2378, *p237C;           /* 0x2378 */
    int w2380;                     /* 0x2380 */
    char a2384[0x5D52 - 0x2384];   /* 0x2384 */
    unsigned char b5D52;           /* 0x5D52 */
    char pad5D53[0x5E44 - 0x5D53];
    Rec recs[8];                   /* 0x5E44 */
    char pad5FA4[0x5FBC - 0x5FA4];
    short s5FBC;                   /* 0x5FBC */
    char pad5FBE[0x604F - 0x5FBE];
    unsigned char b604F, b6050;    /* 0x604F */
    char pad6051[0x60A0 - 0x6051];
    short s60A0;                   /* 0x60A0 */
    char pad60A2;
    unsigned char b60A3;           /* 0x60A3 */
} G;

typedef struct {
    char pad0[0x37];
    unsigned char b37;             /* 0x37 */
    char pad38[2];
    unsigned char b3A;             /* 0x3A */
} Opt;

register G *g asm("r14");

extern Chara *D_7F9CC[];
extern Rec D_7FC7C[], D_7FB64[];
extern float D_5813E8;
extern char *D_580D10;
extern int D_580CF8;
extern unsigned char D_580CAB, D_58FDAF;
extern unsigned char D_5818F6[];
extern Opt D_120520;

extern void F_53E74(int, int, Node *, int);
extern void F_52A98(Node *, Node *);
extern void F_549CC(void);
extern void F_67CB0(void);
extern void F_43FDC(Chara *);
extern void fill_word_block(void *, int, int);
extern void copy_word_block(void *, void *, int);
extern void F_42E38(unsigned short);

void F_3FE98(void)
{
    Chara *p;
    Rec *d, *s;
    int a, b;

    p = D_7F9CC[g->bB8];
    g->p88 = p;
    g->p8C = p->w40;
    g->f16C = p->f48;
    g->f1B4 = p->f58 * D_5813E8;
    g->s1AC = p->h60;
    g->wDD4 = p->w44;
    g->wEA0 = p->b72;
    g->b604F = p->b67[g->bB9 * 2];
    g->b6050 = p->b6B[g->bB9 * 2];
    g->fA8 = p->f5C;
    g->f14 += p->f5C;
    g->wEA4 = -0x10;
    g->f15C = 1.4f;
    g->f160 = 1.5f;
    g->f164 = 1.3f;
    g->f168 = 1.8f;
    g->b5D52 = 1;
    D_580D10 = g->a2384;
    D_580CF8 = g->w2380;
    g->w2374 = p->w3C;
    a = p->w3C;
    b = a + 0x7BC;
    F_53E74(0, 0x40, g->p2378, a);
    F_53E74(0x21, 2, g->p237C, b);
    F_52A98(g->p2378, 0);
    F_52A98(g->p237C, 0);
    if (D_580CAB == 0)
        F_549CC();
    D_58FDAF = 0xA;
    F_67CB0();
    F_43FDC(p);
    g->s60A0 = p->h6E;
    g->b60A3 = 0;
    d = g->recs;
    s = p->recs;
    if (g->bB8 == 0xA && (D_120520.b3A == 0 || D_120520.b37 != 0))
        s = D_7FC7C;
    else if (g->bB8 == 2 && D_5818F6[g->b8] != 0)
        s = D_7FB64;
    fill_word_block(d, 0x58, -1);
    if (s != (Rec *)-1) {
        while (s->h2 >= 0) {
            copy_word_block(d, s, 0xB);
            s++;
            d++;
        }
        g->s5FBC = s->b13;
    } else {
        g->s5FBC = 0;
    }
    if (D_580CAB == 0) {
        g->w0 |= 0x400;
        F_42E38(*g->p8C);
    }
}
