/* FUNC 0x4BC90 0x304 */
/* RODATA 0xA1CEC */
typedef struct {
    char pad0[0x72];
    unsigned short h72, h74;       /* 0x72 */
    char b76[8], b7E[8], b86[0x10], b96[8], b9E[8];
} Chara;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x4C - 4];
    union {
        int w;
        struct {
            unsigned char b0, b1;
            unsigned short h2;
        } s;
    } u4C;                         /* 0x4C */
    char pad50[0x64 - 0x50];
    short s64, s66;                /* 0x64 */
    char pad68[4];
    int w6C;                       /* 0x6C */
    char pad70[0x8C - 0x70];
    Chara *p8C;                    /* 0x8C */
    char pad90[0xAE - 0x90];
    short sAE, sB0;                /* 0xAE */
    char padB2[0xBA - 0xB2];
    unsigned char bBA;             /* 0xBA */
    char padBB[0x2338 - 0xBB];
    int w2338;                     /* 0x2338 */
    char pad233C[0x6040 - 0x233C];
    short s6040;                   /* 0x6040 */
    char pad6042[0x6053 - 0x6042];
    unsigned char b6053, b6054;    /* 0x6053 */
} Player;

typedef struct {
    float x, y;
} Vec2;

register Player *g asm("r14");

extern Vec2 D_58172C;
extern int F_42E38(unsigned short);
extern void measure_room_to_roll(void);
extern void F_4BC2C(char *, unsigned char);

void F_4BC90(void)
{
    int f = g->w6C;
    int k = g->u4C.w;
    Chara *p, *q;
    short t, u;
    float x, y;

    switch (g->bBA) {
    case 0:
        f |= 0x408000;
        g->w6C = f;
        g->w2338 = 0;
        g->bBA = 1;
    case 1:
        q = g->p8C;
        if (!(g->w0 & 0x2000))
            break;
        F_42E38(f & 0x100 ? q->h74 : q->h72);
        if ((g->w0 & 0x4000000) || g->s66 <= 0) {
            g->bBA = 5;
            g->b6054 = 0;
            break;
        }
        g->sB0 = 0;
        g->bBA = 2;
    case 2:
        t = g->sAE;
        u = g->sB0;
        if (t > 0 && t > u * 4) {
            t--;
            if (t <= 0) {
                g->w0 &= ~0x8000000;
                t = 0;
            }
            g->sAE = t;
            break;
        }
        g->sAE = 0;
        g->b6054 = 0;
        g->b6053 = 0;
        g->s64 = 0;
        g->s6040 = 0;
        g->bBA = 3;
        g->w0 &= ~0x8000000;
    case 3:
        if (g->u4C.s.h2 == 0 && g->s64 <= 0x27)
            break;
        g->w0 &= ~4;
        p = g->p8C;
        g->w0 &= ~0x2000000;
        if (k & 2)
            F_4BC2C(p->b9E, 1);
        else if (k & 4)
            F_4BC2C(p->b76, 2);
        else if (k & 8)
            F_4BC2C(p->b96, 3);
        else {
            measure_room_to_roll();
            x = D_58172C.x;
            y = D_58172C.y;
            if (k & 0x10) {
                if (k & 0x40) {
                    if (x >= 10000.0f) {
                        if (y >= 10000.0f)
                            F_4BC2C(p->b76, 0);
                        else
                            F_4BC2C(p->b7E, 5);
                    } else
                        F_4BC2C(p->b86, 4);
                } else if (k & 0x20) {
                    if (y >= 10000.0f) {
                        if (x >= 10000.0f)
                            F_4BC2C(p->b76, 0);
                        else
                            F_4BC2C(p->b86, 4);
                    } else
                        F_4BC2C(p->b7E, 5);
                } else if (x > y) {
                    if (x >= 10000.0f)
                        F_4BC2C(p->b86, 4);
                    else
                        F_4BC2C(p->b76, 0);
                } else {
                    if (y >= 10000.0f)
                        F_4BC2C(p->b7E, 5);
                    else
                        F_4BC2C(p->b76, 0);
                }
            } else
                F_4BC2C(p->b76, 0);
        }
        g->bBA = 4;
        break;
    case 4:
        if (!(f & 0x20000000)) {
            if (!(g->w0 & 0x10))
                break;
            f &= 0x7FFFFFFF;
            g->w6C = f;
        }
        g->u4C.w = 0;
        break;
    case 5:
        break;
    }
}
