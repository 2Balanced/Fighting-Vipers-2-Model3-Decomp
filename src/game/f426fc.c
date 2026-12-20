/* FUNC 0x426FC 0x11C */
typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xE8 - 0xB9];
    int wE8;                       /* 0xE8 */
} Player;

register Player *g asm("r14");

extern int D_ED480[][16], D_ED9C0[][16], D_120D60[];
extern unsigned char D_120557;
extern int D_58FD4C;
extern void sound_play_game(int);

void F_426FC(short a, short b, unsigned char **pp)
{
    unsigned char *p = *pp;
    int n;

    if (g->wE8 & ((int *)p)[1]) {
        if (a == b && !(D_58FD4C & 0xC0000)) {
            if (p[3] == 0x15) {
                n = 0xBD5000;
                if (g->b8 == 0)
                    n = 0xBC5000;
                sound_play_game(n);
            } else {
                if (D_120557 == 3)
                    n = D_ED9C0[p[3]][g->bB8];
                else
                    n = D_ED480[p[3]][g->bB8];
                if (n != 0) {
                    if (g->b8 != 0)
                        n += D_120D60[g->bB8];
                    sound_play_game(n);
                }
            }
        }
    }
    p += 8;
    *pp = p;
}
