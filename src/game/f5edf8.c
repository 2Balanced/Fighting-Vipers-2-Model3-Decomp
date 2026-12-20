/* FUNC 0x5EDF8 0x170 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    unsigned char b8;              /* 0x8 */
    char pad9[0x55 - 9];
    unsigned char b55;             /* 0x55 */
} Obj;

typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
    unsigned char bB9;             /* 0xB9 */
    char padBA[0x5DD4 - 0xBA];
    unsigned char b5DD4;           /* 0x5DD4 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *D_7511C, *D_75120;
extern int D_591D14, D_581408, D_3179CC, D_3179DC;
extern unsigned char D_58145E, D_120557;
extern int D_EE000[], D_EE040[], D_EE080[];
extern void F_5F340(void), F_60774(void), F_601D0(void), F_606D0(void);
extern void F_70EBC(unsigned char);
extern void sound_play_game(int);

void F_5EDF8(void)
{
    int b;
    int *p;

    if (!(D_591D14 & 0x4000000) && !(cur->w0 & 0xA)) {
        b = cur->b55;
        if (cur->b8 == 0) {
            g = D_7511C;
            g2 = D_75120;
            p = &D_3179CC;
        } else {
            g = D_75120;
            g2 = D_7511C;
            p = &D_3179DC;
        }
        if (!(cur->w0 & 0x20)) {
            if (D_581408 > 0x5F)
                F_5F340();
            if (b & 7) {
                if (b & 2)
                    g->b5DD4 = 2;
                else
                    g->b5DD4 = b & 1;
                if (*p & 2) {
                    D_58145E = 1;
                    F_70EBC(1);
                }
            }
            if ((b & 0xF) || D_581408 <= 0x3E) {
                F_60774();
                if (D_120557 == 3)
                    sound_play_game(D_EE080[g->bB8]);
                else if (g->bB9 == 0)
                    sound_play_game(D_EE000[g->bB8]);
                else
                    sound_play_game(D_EE040[g->bB8]);
                cur->w0 |= 0x20;
            }
        }
    }
    F_601D0();
    F_606D0();
}
