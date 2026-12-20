/* FUNC 0x41A54 0x10C */
typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 9];
    unsigned char bB8;             /* 0xB8 */
} Player;

register Player *g asm("r14");

extern int D_ED480[][16], D_ED9C0[][16], D_120D60[];
extern unsigned char D_120557;
extern int D_58FD4C;
extern void sound_play_game(int);

void F_41A54(short a, short b, unsigned char **pp)
{
    unsigned char *p = *pp;
    int n;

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
    p += 4;
    *pp = p;
}
