/* FUNC 0x69574 0x144 */
#include "book.h"

extern unsigned char D_58145A, D_58145C, D_58145F, D_580B40, D_580B41, D_58FD9A, D_58FD9B;
extern unsigned int D_580B64, D_580B68, D_580B6C, D_58140C, D_11F6D4;
extern int D_58FD54;
extern Best D_11F6E0[], D_11F760[];
extern unsigned char *D_7511C, *D_75120;
extern void ranking_make_place(void);

/* Has the player a place in one of the rankings? Then the name entry is next, else GAME OVER. */
void name_entry_check(void)
{
    unsigned char *p;
    int n;
    unsigned int t;

    if (D_58145A != 1)
        p = D_75120;
    else
        p = D_7511C;
    n = p[0xB8];
    D_580B41 = n;
    D_580B64 = 0;
    if (D_58145F != 0) {
        t = D_58145C - 1;
        D_580B6C = t;
        if (D_11F760[n].value < t)
            D_580B64 = 8;
    } else {
        t = D_58140C;
        D_580B40 = 0;
        D_580B68 = t;
        if (t < D_11F6E0[n].value)
            D_580B64 = 4;
        if (t < D_11F6D4) {
            ranking_make_place();
            D_580B64 |= 2;
        }
    }
    if (D_580B64 != 0) {
        D_58FD9A = 0xF;
        D_58FD9B = 0;
        D_58FD54 = 0x800;
    } else
        D_58FD9A = 0x12;
}
