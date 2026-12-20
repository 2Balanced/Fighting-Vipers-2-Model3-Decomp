/* FUNC 0x40134 0x3A4 */
/* RODATA 0xA1508 */
typedef struct Player {
    unsigned int w0;               /* 0x0 */
    char pad4[0x8 - 0x4];
    unsigned char b8;              /* 0x8 */
    char pad9[0x44 - 0x9];
    struct Player *p44;            /* 0x44 */
    char pad48[0x4C - 0x48];
    unsigned char b4C;             /* 0x4C */
    char pad4D[0x58 - 0x4D];
    float f58;                     /* 0x58 */
    char pad5C[0x5E - 0x5C];
    short s5E;                     /* 0x5E */
    char pad60[0x64 - 0x60];
    short s64;                     /* 0x64 */
    char pad66[0x84 - 0x66];
    int w84;                       /* 0x84 */
    char pad88[0xE8 - 0x88];
    unsigned int wE8;              /* 0xE8 */
    char padEC[0x1AE - 0xEC];
    unsigned short s1AE;           /* 0x1AE */
    char pad1B0[0xDBC - 0x1B0];
    void *pDBC, *pDC0;             /* 0xDBC */
    char padDC4[0xDCC - 0xDC4];
    void *pDCC;                    /* 0xDCC */
    char padDD0[0xF28 - 0xDD0];
    short sF28;                    /* 0xF28 */
    char padF2A[0x1A28 - 0xF2A];
    short s1A28, s1A2A;            /* 0x1A28 */
    char pad1A2C[0x1B08 - 0x1A2C];
    short s1B08;                   /* 0x1B08 */
    char pad1B0A[0x5FC8 - 0x1B0A];
    float f5FC8, f5FCC;            /* 0x5FC8 */
    char pad5FD0[0x603A - 0x5FD0];
    short s603A;                   /* 0x603A */
    char pad603C[0x603E - 0x603C];
    short s603E;                   /* 0x603E */
    char pad6040[0x6057 - 0x6040];
    unsigned char b6057;           /* 0x6057 */
    char pad6058;
    unsigned char b6059, b605A;    /* 0x6059 */
    char pad605B[0x6077 - 0x605B];
    signed char b6077;             /* 0x6077 */
    char pad6078[0x6338 - 0x6078];
    float m6338[28][12];           /* 0x6338 */
    float m6878[28][12];           /* 0x6878 */
} Player;

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern int D_591D14;
extern float D_5817F4;
extern unsigned char D_580F00;
extern char D_30E050[], D_30E054[], D_30E058[], D_30E05C[], D_30E060[], D_30E064[], D_30E068[], D_30E06C[], D_30E070[], D_30E084[], D_30E088[];
extern float cos_angle(int), sin_angle(int);
extern int stopwatch1_read();
extern void stopwatch1_start(void), F_404D8(void), F_4067C(void), F_40528(void), F_446D4(void), F_4293C(void), F_41250(void), F_48604(void), F_48FF4(void), F_41364(void), F_41444(void),
    player_move_step(void), F_42988(void), F_683B0(void), F_67DDC(void), F_42818(void), F_44B78(void), F_53484(void);
extern void transform_32_points(void *, void *);

void F_40134(void)
{
    unsigned int w;
    short n;
    void *t;

    g = cur;
    g2 = g->p44;
    if (!(D_591D14 & 0x4000000)) {
        g->w0 |= 0x10000;
        g->f5FC8 = sin_angle(g->s1AE);
        g->f5FCC = cos_angle(g->s1AE);
        if (g->b8 == 0) {
            F_404D8();
            if (g2->w0 & 1)
                F_4067C();
        } else if (!(g2->w0 & 1)) {
            F_40528();
        }
        if (g->b4C != 7)
            g->w84 = 0;
        g->f58 += D_5817F4;
        g->s5E = g->f58;
        if (g->b6077 > 0) {
            g->f58 = g->f58 - 0.8;
            g->b6077--;
            g->s5E = g->f58;
        }
        if (g->s5E == g->s1B08)
            g->w0 &= ~0x10000;
        w = g->w0;
        w &= ~0x80102000;
        g->wE8 &= ~0xE000;
        if ((w & 0x1010000) == 0x1010000) {
            g->s64++;
            if (g->s1A28 <= g->s5E) {
                w |= 0x80000000;
                if (g->s1A2A == 0)
                    w |= 0x2000;
            }
            n = g->s603E;
            n--;
            if (n > 0)
                g->s603E = n;
            else
                g->s603E = 0;
            n = g->s603A;
            n--;
            if (n > 0)
                g->s603A = n;
            else
                g->s603A = 0;
            if (g->sF28 != 0)
                g->sF28--;
            if (g->b6057 != 0)
                g->b6057--;
            if (g->b6059 != 0)
                g->b6059--;
            if (g->b605A != 0)
                g->b605A--;
        }
        g->w0 = w;
        stopwatch1_read(D_30E050);
        stopwatch1_start();
        F_446D4();
        F_4293C();
        F_41250();
        F_48604();
        F_48FF4();
        F_41364();
        stopwatch1_read(D_30E054);
        stopwatch1_start();
        F_41444();
        stopwatch1_read(D_30E058);
        stopwatch1_start();
        player_move_step();
        stopwatch1_read(D_30E05C);
        stopwatch1_start();
        F_42988();
        stopwatch1_read(D_30E060);
        stopwatch1_start();
        F_683B0();
        stopwatch1_read(D_30E064);
        stopwatch1_start();
        F_67DDC();
        stopwatch1_read(D_30E068);
        stopwatch1_start();
        F_42818();
        stopwatch1_read(D_30E06C);
        stopwatch1_start();
        F_44B78();
        stopwatch1_read(D_30E070);
        stopwatch1_start();
        if (!(D_580F00 & 0x20))
            F_53484();
    }
    if (D_580F00 & 0x20)
        F_53484();
    stopwatch1_read(D_30E084);
    stopwatch1_start();
    t = g->pDBC;
    g->pDBC = g->pDC0;
    g->pDC0 = t;
    transform_32_points(g->m6338, g->pDBC);
    transform_32_points(g->m6878, g->pDCC);
    stopwatch1_read(D_30E088);
    stopwatch1_start();
    g->w0 |= 0x1000000;
}
