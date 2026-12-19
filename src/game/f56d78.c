/* FUNC 0x56D78 0x1A4 */
typedef struct {
    int w0;                        /* 0x0 */
    unsigned char b4;              /* 0x4 */
    unsigned char b5;              /* 0x5 */
    unsigned char b6[2];           /* 0x6 */
    float f8[3];                   /* 0x8 */
    float f14[3];                  /* 0x14 */
    float pts[2][34][3];           /* 0x20 */
} Rec;                             /* 0x350 */

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0x6338 - 9];
    float m6338[16][12];           /* 0x6338 */
} Player;

register Player *g asm("r14");

extern Rec D_407368[][11];
extern char D_4065A8[][11][0xA0];
extern char D_40BC48[][11][0x1000];
extern unsigned char D_2750E8[], D_275100[];
extern void F_21BCC();
extern void F_1FC0(void), F_201C(void);
extern void F_2078(float *);
extern void F_22474(float *, float, float, float);

void F_56D78(int n, unsigned char a, float *p, float *q)
{
    float v[3];
    int k = g->b8;
    Rec *r = &D_407368[k][n];
    unsigned char *t;
    float *s;
    float (*m)[12];
    int i, j;

    r->w0 = 1;
    r->b4 = 0;
    r->b5 = a;
    for (i = 0; i < 3; i++) {
        r->f8[i] = p[i];
        r->f14[i] = q[i];
    }
    if (!(g->w0 & 0x2000000))
        t = D_2750E8;
    else
        t = D_275100;
    F_21BCC(D_4065A8[k][n], 0xD6F, D_40BC48[k][n]);
    F_1FC0();
    m = g->m6338;
    for (i = 0; i < 2; i++) {
        F_2078(m[t[n * 2 + i]]);
        F_22474(v, r->f8[0], r->f8[1], r->f8[2]);
        r->b6[i] = t[n * 2 + i];
        s = r->pts[i][0];
        s--;
        for (j = 0; j < 34; j++) {
            *++s = v[0];
            *++s = v[1];
            *++s = v[2];
        }
    }
    F_201C();
}
