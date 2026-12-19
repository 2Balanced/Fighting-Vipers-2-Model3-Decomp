/* FUNC 0x55E98 0x140 */
typedef struct {
    int kind;                      /* 0x0 */
    int len;                       /* 0x4 */
} Pack;

typedef struct {
    Pack *a;                       /* 0x0 */
    int b, c;                      /* 0x4 */
    unsigned char d;               /* 0xC */
    short e;                       /* 0xE */
} Ent;

typedef struct {
    int n;                         /* 0x0 */
    int w4;                        /* 0x4 */
    Ent ent[0x80];                 /* 0x8 */
} Queue;                           /* 0x808 */

extern int D_2750E4, D_580D20, D_2750BC, D_2750D8;
extern Queue D_33BCDC[];
extern int F_55FD8(void);
extern void F_56070(Ent *, Pack *);
extern void F_55A04(int);
extern void F_564E0(void);

void F_55E98(void)
{
    Ent *e;
    Pack *q;
    int n;

    if (F_55FD8() == 1) {
        D_2750E4 = 0;
        D_580D20 = -1;
    } else {
        D_580D20++;
        if (D_580D20 > 4)
            D_580D20 = 0;
        n = D_33BCDC[D_580D20].w4;
        e = &D_33BCDC[D_580D20].ent[n];
        q = e->a;
        if (n != D_33BCDC[D_580D20].n) {
            D_2750E4 = 0;
            F_56070(e, q);
            if (D_2750BC != 0) {
                D_2750D8 = D_580D20;
                D_580D20--;
            } else {
                D_2750D8 = 0x63;
                n++;
                if (n >= 0x80)
                    n = 0;
                D_33BCDC[D_580D20].w4 = n;
            }
        } else {
            F_55A04(D_580D20);
            D_2750E4 = 1;
        }
    }
    F_564E0();
}
