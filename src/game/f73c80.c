/* FUNC 0x73C80 0x230 */
typedef struct {
    int w0;                        /* 0x0 */
    float scale;                   /* 0x4 */
    char pad8[0x18 - 8];
    short *model;                  /* 0x18 */
    char pad1C[2];
    short frame;                   /* 0x1E */
    char pad20[4];
    float m[4][12];                /* 0x24 */
} Obj;

typedef struct {
    char pad0[0x20];
    unsigned short h20;            /* 0x20 */
} Scene;

extern Scene *D_580DF0;
extern unsigned short D_580DF4, D_580DD8, D_29290A, D_29290C;
extern unsigned char D_580DCC;
extern short D_580DD2;
extern Obj *D_274DB4[8];
extern void F_53CC8(Obj *p);
extern void F_1FC0(void), F_201C(void);
extern void F_2078(void *);
extern void F_25E8(float, float, float);
extern void F_6B3C();

void F_73C80(void)
{
    Scene *sc = D_580DF0;
    int i;

    D_580DF4 += D_29290A;
    D_580DD8 += D_29290C;
    if (sc->h20 == 5 && D_580DCC == 2)
        return;
    for (i = 0; i < 8; i++) {
        Obj *p = D_274DB4[i];
        short *m;
        float s;

        if (p->w0 == 0)
            continue;
        p->frame = D_580DD2;
        F_53CC8(p);
        F_1FC0();
        m = p->model;
        s = p->scale;
        F_2078(p->m[0]);
        F_25E8(s, s, s);
        F_6B3C(m[0]);
        F_2078(p->m[1]);
        F_25E8(s, s, s);
        F_6B3C(m[1]);
        F_2078(p->m[2]);
        F_25E8(s, s, s);
        F_6B3C(m[2]);
        if (m[3] > 0) {
            int show = 1;

            if ((sc->h20 == 3 && D_580DD2 > 0x4D) || (sc->h20 == 0 && D_580DD2 > 0xAD)
                || (sc->h20 == 2 && D_580DD2 > 0x154)
                || (sc->h20 == 8 && D_580DD2 >= 0x51 && D_580DD2 <= 0x9D)
                || (sc->h20 == 10 && D_580DD2 >= 0x27 && D_580DD2 <= 0x4D)
                || (sc->h20 == 7 && ((D_580DD2 >= 0x3A && D_580DD2 <= 0x4A) || (D_580DD2 >= 0x83 && D_580DD2 <= 0xCC))))
                show = 0;
            if (show) {
                F_2078(p->m[3]);
                F_25E8(s, s, s);
                F_6B3C(m[3]);
            }
        }
        F_201C();
    }
}
