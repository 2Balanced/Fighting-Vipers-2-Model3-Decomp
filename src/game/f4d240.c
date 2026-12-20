/* FUNC 0x4D240 0x32C */
/* RODATA 0xA1D50 */
typedef struct {
    char pad0[0xC];
    int *pC;                       /* 0xC */
} Sound;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x1C - 4];
    float f1C, f20, f24;           /* 0x1C */
    char pad28[0x4E - 0x28];
    unsigned short h4E;            /* 0x4E */
    int w50;                       /* 0x50 */
    char pad54[4];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
    char pad60[0x66 - 0x60];
    short s66;                     /* 0x66 */
    char pad68[4];
    int w6C;                       /* 0x6C */
    char pad70[0xAE - 0x70];
    short sAE;                     /* 0xAE */
    char padB0[0xBA - 0xB0];
    unsigned char bBA;             /* 0xBA */
    char padBB[0xFC - 0xBB];
    float fFC;                     /* 0xFC */
    char pad100[0x1B0 - 0x100];
    float f1B0;                    /* 0x1B0 */
    char pad1B4[0xE88 - 0x1B4];
    int wE88;                      /* 0xE88 */
    char padE8C[0xEEA - 0xE8C];
    short sEEA;                    /* 0xEEA */
    char padEEC[0x19E0 - 0xEEC];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A04 - 0x19E4];
    float f1A04;                   /* 0x1A04 */
    char pad1A08[0x1A30 - 0x1A08];
    short s1A30, s1A32, s1A34, s1A36; /* 0x1A30 */
    char pad1A38[0x6038 - 0x1A38];
    short s6038;                   /* 0x6038 */
    char pad603A[0x6053 - 0x603A];
    unsigned char b6053, b6054;    /* 0x6053 */
} Player;

register Player *g asm("r14");

extern float D_5813E8;
extern Sound *D_58FD90;
extern int F_42E60(unsigned short);
extern void F_43BD8(int, int);
extern void F_43E84(short);
extern int F_4B270(float);
extern void note_sound_for_replay(int), sound_play_game(int), play_char_sound_noted(int);

void F_4D240(void)
{
    float v;
    short t, d;
    unsigned char st = g->bBA;
    int w;

    switch (st) {
    case 0:
        F_42E60(g->h4E);
        g->w0 |= 0x8000000;
        g->f1B0 = D_5813E8;
        g->f1C = g->f24 = 0;
        if (g->f20 == 0) {
            g->f20 = 0.08f;
        } else {
            v = g->f20;
            v = v / 2.0f + g->fFC / 4.0f;
            if (v < -0.15)
                v = -0.15f;
            else if (v > 0.15)
                v = 0.15f;
            if (g->b6053 == 2 && v > 0.1)
                v = 0.1f;
            if (g->b6053 == 3 && v > 0.03)
                v = 0.03f;
            if (g->b6053 > 3 && v > 0.0)
                v = 0;
            g->f20 = v;
        }
        F_43BD8(g->w0, g->w6C);
        t = F_4B270(g->f1A04);
        t = t <= g->s1A34 ? g->s1A34 - t : 1;
        d = g->sEEA;
        g->s5E = t;
        g->f58 = t;
        g->w6C &= ~0x1000000;
        if (d != 0) {
            F_43E84(d);
            g->sAE = 0;
            g->s6038 = 0;
        } else {
            d = g->s6038;
            d >>= 1;
            if (d >= g->s66)
                d = g->s66 - 1;
            if (d >= 0x1F)
                d = 0x1E;
            g->sAE = d + (d >> 1);
            if (d != 0 && g->b6053 == 1)
                F_43E84(d);
        }
        w = g->wE88;
        if (w == 0)
            w = *D_58FD90->pC;
        note_sound_for_replay(w);
        sound_play_game(w);
        g->bBA++;
    case 1:
        if (g->s5E < g->s1A36)
            break;
        play_char_sound_noted(0);
        g->b6054 = 0;
        g->bBA++;
    case 2:
        if (g->s5E < g->s1A30)
            break;
        if (g->w19E0 & 0x20000) {
            g->w50 = 0xB000000;
        } else {
            g->w0 &= ~0x8000000;
            g->w50 = 0x1000000;
        }
        break;
    }
}
