/* FUNC 0x48B88 0x194 */
/* RODATA 0xA1B00 */
typedef struct {
    char pad0[0x70];
    unsigned char b70;             /* 0x70 */
    unsigned char b71;             /* 0x71 */
} Sub;

typedef struct {
    short s0, s2;
    short s4;                      /* 0x4 */
} Ent;

typedef struct {
    char pad0[0x4A];
    unsigned short h4A;            /* 0x4A */
    int w4C;                       /* 0x4C */
    char pad50[0x58 - 0x50];
    float f58;                     /* 0x58 */
    unsigned short h5C;            /* 0x5C */
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0x84 - 0x70];
    int w84;                       /* 0x84 */
    Sub *p88;                      /* 0x88 */
    char pad8C[0x94 - 0x8C];
    float f94, f98, f9C;           /* 0x94 */
    char padA0[0xBA - 0xA0];
    unsigned char bBA;             /* 0xBA */
    char padBB[0x130 - 0xBB];
    float f130, f134, f138;        /* 0x130 */
    char pad13C[0x1B0 - 0x13C];
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0x1B9 - 0x1B4];
    unsigned char b1B9;            /* 0x1B9 */
    char pad1BA[0x1A32 - 0x1BA];
    short s1A32;                   /* 0x1A32 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern float D_5813E8;
extern Ent *F_411CC(unsigned short, unsigned char);
extern unsigned short F_48B04(int, int);
extern int F_42E38(unsigned short);
extern void F_48B30(int, int);

void F_48B88(int a, int b, unsigned char c)
{
    unsigned short id = g->h4A;
    Sub *s = g->p88;
    Ent *e;
    short t;
    int n;

    if (b & 0x20000000)
        n = s->b71;
    else if (b & 0x800000)
        n = 0x28;
    else
        n = s->b70;
    g->b1B9 = n;
    if (id == 0 || (e = F_411CC(id, 3)) == 0 || (t = e->s4) == 0)
        id = F_48B04(a, b);
    if (id != g->h5C) {
        t = g->s5E;
        F_42E38(id);
        if (!(g->w6C & 0x80000)) {
            a &= 0xFFFF;
            g->bBA = 1;
            g->w4C = a;
            g->w84 = b;
            return;
        }
        if (c != 0) {
            short m = g->s1A32;

            if (t > m)
                t = m;
            g->s5E = t;
            g->f58 = t;
        }
    }
    if (b & 0x8000000) {
        float x = g2->f94;
        float y = g2->f98;
        float z = g2->f9C;

        g->f130 = x;
        g->f134 = y;
        g->f138 = z;
        g->f1B0 = D_5813E8;
    }
    if (b & 0x10000000) {
        F_48B30(a, b);
        return;
    }
    g->w4C = a;
    g->w84 = b;
}
