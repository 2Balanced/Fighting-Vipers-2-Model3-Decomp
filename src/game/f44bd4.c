/* FUNC 0x44BD4 0x868 */
/* RODATA 0xA1650 */
typedef struct {
    int w0;                        /* 0x0 */
    void (*p4)(void);              /* 0x4 */
    char pad8[0x44 - 8];
    float f44, f48, f4C, f50;      /* 0x44 */
    char pad54[0x5C - 0x54];
    float f5C, f60;                /* 0x5C */
    char pad64[0x74 - 0x64];
    float f74, f78;                /* 0x74 */
    char pad7C[0x84 - 0x7C];
    int w84, w88;                  /* 0x84 */
    char pad8C[0x94 - 0x8C];
    int w94;                       /* 0x94 */
    char pad98[0xAC - 0x98];
    float fAC, fB0, fB4, fB8;      /* 0xAC */
    int wBC, wC0, wC4, wC8, wCC;   /* 0xBC */
    char padD0[7];
    unsigned char bD7, bD8, bD9;   /* 0xD7 */
} Obj;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x5E - 4];
    short s5E;                     /* 0x5E */
    char pad60[0x6C - 0x60];
    int w6C;                       /* 0x6C */
    char pad70[0xE8 - 0x70];
    int wE8;                       /* 0xE8 */
    char padEC[0x1BC - 0xEC];
    char a1BC[0x900];              /* 0x1BC */
    char padABC[0xDD8 - 0xABC];
    float vDD8[3], vDE4[3], vDF0[3], vDFC[3]; /* 0xDD8 */
    char padE08[0xE30 - 0xE08];
    float fE30, fE34;              /* 0xE30 */
    char padE38[0xE6C - 0xE38];
    unsigned int wE6C, wE70;       /* 0xE6C */
    char padE74[0xE78 - 0xE74];
    unsigned int wE78, wE7C, wE80, wE84; /* 0xE78 */
    char padE88[0xE8C - 0xE88];
    int wE8C, wE90, wE94, wE98, wE9C;  /* 0xE8C */
    char padEA0[0xEA8 - 0xEA0];
    unsigned int wEA8, wEAC;       /* 0xEA8 */
    char padEB0[0xEB4 - 0xEB0];
    int wEB4;                      /* 0xEB4 */
    char padEB8[0xEFB - 0xEB8];
    unsigned char bEFB;            /* 0xEFB */
    char padEFC[0x1A2C - 0xEFC];
    short s1A2C;                   /* 0x1A2C */
    char pad1A2E[0x1A74 - 0x1A2E];
    unsigned char b1A74;           /* 0x1A74 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Obj *D_75124;
extern Player *D_7511C, *D_75120;
extern int D_591D14, D_274990, D_274964;
extern char D_30E00C[], D_30E010[], D_30E014[], D_30E018[], D_30E01C[], D_30E020[], D_30E024[], D_30E028[], D_30E02C[], D_30E030[], D_30E034[], D_30E038[], D_30E03C[], D_30E040[], D_30E044[];
extern const unsigned int D_7AB14[];
extern void stopwatch0_start(void), F_464C4(void), F_44D08(void);
extern void F_46F68(float *), F_45BDC(Player *), F_45CC4(Player *), F_57310(Player *);
extern void F_483B0(void), F_47B64(void), F_467A8(void), F_4543C(void), F_455D4(void), F_48098(void), F_467E4(void), F_47570(void), F_48020(void), F_45D00(void);
extern void fill_word_block(void *, int, int);
extern int stopwatch0_read();

void F_44BD4(void)
{
    if (!(D_591D14 & 0x4000000)) {
        cur = D_75124;
        g = D_7511C;
        g2 = D_75120;
        stopwatch0_start();
        cur->bD7 = 0;
        cur->bD9 = 0;
        cur->wBC = cur->wC0 = 0;
        cur->w94 = 0;
        cur->wC4 = 0;
        cur->wC8 = 0;
        cur->wCC = D_274990;
        cur->f5C = 0;
        cur->f60 = 0;
        g->bEFB = 0;
        g2->bEFB = 0;
        g->wE8C = 0;
        g->wE90 = 0;
        g->wE94 = 0;
        g->wE98 = 0;
        g->wE9C = 0;
        g->wEB4 = 0;
        g2->wE8C = 0;
        g2->wE90 = 0;
        g2->wE94 = 0;
        g2->wE98 = 0;
        g2->wE9C = 0;
        g2->wEB4 = 0;
        g->fE30 = g->fE34 = 0;
        g2->fE30 = g2->fE34 = 0;
        D_274964 = 0;
        F_464C4();
        cur->f4C = cur->f44;
        cur->f50 = cur->f48;
        fill_word_block(g->a1BC, 0x240, 0);
        fill_word_block(g2->a1BC, 0x240, 0);
        cur->p4 = F_44D08;
        stopwatch0_read(D_30E00C);
        stopwatch0_start();
    }
}

void F_44D08(void)
{
    float zero = 0;

    stopwatch0_start();
    if (D_591D14 & 0x4000000)
        return;
    g = D_7511C;
    g2 = D_75120;
    cur = D_75124;
    g->w0 &= ~0x20000;
    g2->w0 &= ~0x20000;
    g->wE70 = g->wE6C;
    g2->wE70 = g2->wE6C;
    cur->wBC = cur->w88;
    if (cur->w94 > 0)
        cur->w94--;
    if (cur->wC8 > 0)
        cur->wC8--;
    if ((g->w6C | g2->w6C) & 0x800000)
        cur->wC8 = 8;
    g->wE8 &= 0xE000;
    g2->wE8 &= 0xE000;
    F_46F68(g->vDD8);
    F_46F68(g->vDE4);
    F_46F68(g->vDF0);
    F_46F68(g->vDFC);
    F_46F68(g2->vDD8);
    F_46F68(g2->vDE4);
    F_46F68(g2->vDF0);
    F_46F68(g2->vDFC);
    g->wE6C = zero;
    g->wEA8 = zero;
    g->wEAC = zero;
    g->wE78 = zero;
    g->wE7C = zero;
    g->wE80 = zero;
    g->wE84 = zero;
    g2->wEA8 = zero;
    g2->wEAC = zero;
    g2->wE6C = zero;
    g2->wE78 = zero;
    g2->wE7C = zero;
    g2->wE80 = zero;
    cur->f74 = zero;
    cur->f78 = zero;
    cur->w84 = zero;
    cur->w88 = zero;
    cur->fAC = zero;
    cur->fB0 = zero;
    cur->fB4 = zero;
    cur->fB8 = zero;
    if ((g->w6C & 0x800000) && g->s5E >= g->s1A2C)
        g->wE7C = D_7AB14[g->b1A74];
    else
        g->wE7C = 0;
    if ((g2->w6C & 0x800000) && g2->s5E >= g2->s1A2C)
        g2->wE7C = D_7AB14[g2->b1A74];
    else
        g2->wE7C = 0;
    F_45BDC(g);
    F_45BDC(g2);
    F_45CC4(g);
    F_45CC4(g2);
    stopwatch0_read(D_30E010);
    stopwatch0_start();
    F_483B0();
    stopwatch0_read(D_30E014);
    stopwatch0_start();
    F_47B64();
    stopwatch0_read(D_30E018);
    stopwatch0_start();
    F_464C4();
    stopwatch0_read(D_30E01C);
    stopwatch0_start();
    F_467A8();
    stopwatch0_read(D_30E020);
    stopwatch0_start();
    F_4543C();
    stopwatch0_read(D_30E024);
    stopwatch0_start();
    F_455D4();
    stopwatch0_read(D_30E028);
    stopwatch0_start();
    F_48098();
    stopwatch0_read(D_30E02C);
    stopwatch0_start();
    F_467E4();
    stopwatch0_read(D_30E030);
    stopwatch0_start();
    F_47570();
    stopwatch0_read(D_30E034);
    stopwatch0_start();
    F_48020();
    stopwatch0_read(D_30E038);
    stopwatch0_start();
    F_45D00();
    stopwatch0_read(D_30E03C);
    stopwatch0_start();
    F_57310(D_7511C);
    stopwatch0_read(D_30E040);
    stopwatch0_start();
    F_57310(D_75120);
    stopwatch0_read(D_30E044);
    stopwatch0_start();
}
