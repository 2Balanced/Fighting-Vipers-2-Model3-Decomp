/* FUNC 0x575D4 0x620 */
typedef struct {
    char pad0[0x28];
    short s28;                     /* 0x28 */
    short s2A;                     /* 0x2A */
    char pad2C[2];
    short s2E;                     /* 0x2E */
    char pad30[0xC];
    float *p3C, *p40;              /* 0x3C */
    char pad44[0x98 - 0x44];
    short s98, s9A, s9C, s9E;      /* 0x98 */
} Chain;                           /* 0xA0 */

typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF44 - 0xB9];
    int wF44;                      /* 0xF44 */
    char padF48[0x6338 - 0xF48];
    float m6338[28][12];           /* 0x6338 */
} Player;

typedef struct {
    unsigned int w0;
} Obj;

register Obj *cur asm("r12");

extern Chain D_471C48[2][16];
extern float D_431C48[2][4][0x2000];
extern char D_2766D0[], D_276720[], D_276738[], D_276750[], D_276954[], D_27696C[], D_2768CC[], D_2767F4[], D_276844[], D_2769BC[], D_276A60[], D_276AE8[];
extern unsigned char D_120557;
extern int D_581438;
extern float *ramobj_load();
extern void F_57BF4(Player *, Chain *, void *);
extern void mtx_push(void), mtx_identity(void), mtx_pop(void);
extern void mtx_store(float *);

void F_575D4(Player *p)
{
    signed char no;
    int i, j;
    float *s, *d, *b;
    float (*m)[12];

    cur->w0 |= 0x80000000;
    no = p->b8;
    switch (p->bB8) {
    case 1:
        ramobj_load(&D_471C48[no][0], 0x4FB, D_431C48[no][0]);
        F_57BF4(p, &D_471C48[no][0], D_2766D0);
        ramobj_load(&D_471C48[no][1], 0x14B1, D_431C48[no][2]);
        D_471C48[no][1].p40 = D_471C48[no][0].p40;
        break;
    case 2:
        ramobj_load(&D_471C48[no][0], 0x502, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x503, D_431C48[no][1]);
        ramobj_load(&D_471C48[no][2], 0x504, D_431C48[no][2]);
        F_57BF4(p, &D_471C48[no][0], D_276720);
        F_57BF4(p, &D_471C48[no][1], D_276738);
        F_57BF4(p, &D_471C48[no][2], D_276750);
        break;
    case 11:
        b = ramobj_load(&D_471C48[no][0], 0x50D, D_431C48[no][0]);
        b = ramobj_load(&D_471C48[no][1], 0x510, b);
        b = ramobj_load(&D_471C48[no][2], 0x511, b);
        b = ramobj_load(&D_471C48[no][3], 0x506, b);
        b = ramobj_load(&D_471C48[no][4], 0x50A, b);
        b = ramobj_load(&D_471C48[no][5], 0x509, b);
        b = ramobj_load(&D_471C48[no][6], 0x508, b);
        b = ramobj_load(&D_471C48[no][7], 0x50B, b);
        ramobj_load(&D_471C48[no][8], 0x507, b);
        F_57BF4(p, &D_471C48[no][0], D_2768CC);
        F_57BF4(p, &D_471C48[no][1], D_276954);
        F_57BF4(p, &D_471C48[no][2], D_27696C);
        j = D_120557 == 0 ? 0x2D : 0x1B;
        for (i = 3; i < 9; i++) {
            D_471C48[no][i].s2E = 3;
            D_471C48[no][i].s98 = j;
            D_471C48[no][i].s9C = 0;
            D_471C48[no][i].s9E = 0;
        }
        break;
    case 3:
        ramobj_load(&D_471C48[no][0], 0x56C, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x5AC, D_431C48[no][2]);
        F_57BF4(p, &D_471C48[no][0], D_2767F4);
        F_57BF4(p, &D_471C48[no][1], D_276844);
        break;
    case 0:
        ramobj_load(&D_471C48[no][0], 0x512, D_431C48[no][0]);
        F_57BF4(p, &D_471C48[no][0], D_2769BC);
        break;
    case 6:
        if ((p->wF44 & 8) && D_581438 > 0x1D) {
            for (i = 0; i < 3; i++)
                D_471C48[no][i].s28 = 0;
        } else {
        ramobj_load(&D_471C48[no][0], 0x525, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x14AD, D_431C48[no][2]);
        F_57BF4(p, &D_471C48[no][0], D_276A60);
        F_57BF4(p, &D_471C48[no][1], D_276AE8);
        }
        break;
    case 4:
        b = ramobj_load(&D_471C48[no][0], 0x4F8, D_431C48[no][0]);
        ramobj_load(&D_471C48[no][1], 0x43A, b);
        for (i = 0; i < 2; i++) {
            s = D_471C48[no][i].p3C;
            d = D_471C48[no][i].p40;
            D_471C48[no][i].s2E = 2;
            for (j = 0; j < D_471C48[no][i].s2A * 3; j++)
                *d++ = *s++;
        }
        break;
    }
    m = p->m6338;
    mtx_push();
    mtx_identity();
    for (i = 0; i < 24; i++)
        mtx_store(m[i]);
    mtx_pop();
}
