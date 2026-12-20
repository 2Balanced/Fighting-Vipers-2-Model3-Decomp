/* FUNC 0x74078 0x1D0 */
typedef struct {
    char pad0[0x18];
    short *p18;                    /* 0x18 */
    char pad1C[2];
    unsigned short h1E, h20;       /* 0x1E */
    char pad22[2];
    float m24[4][12];              /* 0x24 */
} Obj;

extern int D_591D14;
extern unsigned char D_58FD9F, D_581456;
extern unsigned short D_292918;
extern short D_29291A;
extern void F_53CC8(Obj *);
extern void sound_play_game();
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void pmg_draw_model();

void F_74078(Obj *p)
{
    short *q;
    float (*m)[12];
    int i;

    F_53CC8(p);
    if (!(D_591D14 & 0x4000000)) {
        if (p->h1E < p->h20)
            p->h1E++;
        else if (D_58FD9F != 2 || D_581456 != 2)
            p->h1E = 1;
        else
            p->h1E = p->h20;
        if (D_58FD9F == 2 && D_581456 == 2) {
            int n = p->h1E;
            int t = D_292918;

            if (n == t || n == t + 10 || n == t + 20 || n == t + 25 || n == t + 30
                || n == t + 35 || n == t + 40 || n == t + 50 || n == t + 70 || n == t + 90)
                sound_play_game(0xA02E0F);
            if (n == D_29291A) {
                sound_play_game(0xA02E10);
                sound_play_game(0xA02E10);
                sound_play_game(0xA02E10);
            }
        }
    }
    mtx_push();
    q = p->p18;
    m = p->m24;
    for (i = 0; i < 4; i++, q++, m++) {
        if (*q <= 0)
            break;
        mtx_load(*m);
        pmg_draw_model(*q);
    }
    mtx_pop();
}
