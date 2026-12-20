/* FUNC 0x6A02C 0x240 */
#include "book.h"
#include "letter.h"

extern signed char D_580B48, D_580B4C[];
extern unsigned char D_580B41, D_580B40;
extern const TurningLetter D_B2230[];
extern int D_580B64, D_580B68, D_580B6C;
extern Best D_11F760[], D_11F6E0[];
extern Rank D_11F668[];

/* The older name entry: puts the name into the rankings. */
void name_cube_save(void)
{
    char buf[0x100];
    unsigned char i;

    if (D_580B64 & 8) {
        D_11F760[D_580B41].value = D_580B6C;
        for (i = 0; i < 4; i++) {
            if (i <= D_580B48)
                D_11F760[D_580B41].name[i] = D_B2230[D_580B4C[i]].letter;
            else
                D_11F760[D_580B41].name[i] = ' ';
        }
    } else {
        if (D_580B64 & 2) {
            D_11F668[D_580B40].time = D_580B68;
            D_11F668[D_580B40].chara = D_580B41;
            for (i = 0; i < 4; i++) {
                if (i <= D_580B48)
                    D_11F668[D_580B40].name[i] = D_B2230[D_580B4C[i]].letter;
                else
                    D_11F668[D_580B40].name[i] = ' ';
            }
        }
        if (!(D_580B64 & 4))
            return;
        D_11F6E0[D_580B41].value = D_580B68;
        for (i = 0; i < 4; i++) {
            if (i <= D_580B48)
                D_11F6E0[D_580B41].name[i] = D_B2230[D_580B4C[i]].letter;
            else
                D_11F6E0[D_580B41].name[i] = ' ';
        }
    }
    D_580B40 = 0;
}
