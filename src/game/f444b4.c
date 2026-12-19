/* FUNC 0x444B4 0x184 */
typedef struct {
    unsigned int f0 : 3;
    unsigned int mirror : 1;       /* 0x10000000 */
    unsigned int f4 : 28;
    char pad4[12];
} Cfg;                             /* 0x10 */

typedef struct {
    char pad0[0x34];
    short ***w34;                  /* 0x34 */
} Ent;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xB8 - 4];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xF44 - 0xB9];
    unsigned int wF44;             /* 0xF44 */
    char padF48[0x607A - 0xF48];
    signed char b607A;             /* 0x607A */
    signed char b607B;             /* 0x607B */
    char pad607C[4];
    Cfg u6080;                     /* 0x6080 */
    Cfg u6090;                     /* 0x6090 */
    char pad60A0[0x60C4 - 0x60A0];
    int w60C4;                     /* 0x60C4 */
    char pad60C8[0x60D4 - 0x60C8];
    int w60D4;                     /* 0x60D4 */
} Player;

register Player *g asm("r14");

extern Ent *D_7F9CC[];
extern unsigned char D_580F00;
extern void F_44638(Ent *, Cfg *, short *, int *);

void F_444B4(void)
{
    Ent *e = D_7F9CC[g->bB8];
    unsigned int k = (g->wF44 >> 2) & 1;
    Cfg *a = &g->u6080;
    Cfg *b = &g->u6090;
    short **t;

    a->mirror = k;
    b->mirror = k;
    t = e->w34[k];
    if (g->w0 & 0x2000000) {
        F_44638(e, a, t[1], &g->w60D4);
        F_44638(e, b, t[0], &g->w60C4);
        if (D_580F00 & 0x80) {
            if (g->b607A >= 0)
                g->w60C4 = t[0][g->b607A];
            if (g->b607B >= 0)
                g->w60D4 = t[1][g->b607B];
        }
    } else {
        F_44638(e, a, t[0], &g->w60C4);
        F_44638(e, b, t[1], &g->w60D4);
        if (D_580F00 & 0x80) {
            if (g->b607A >= 0)
                g->w60D4 = t[1][g->b607A];
            if (g->b607B >= 0)
                g->w60C4 = t[0][g->b607B];
        }
    }
}
