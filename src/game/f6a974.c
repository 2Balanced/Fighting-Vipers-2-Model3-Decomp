/* FUNC 0x6A974 0x224 */
#include "book.h"
#include "letter.h"

extern signed char D_580B48, D_580B4C[];
extern unsigned char D_580B44[4], D_580B42, D_580B41, D_580B40;
extern const Letter D_B22B0[];
extern int D_580B64, D_580B68, D_580B6C;
extern Best D_11F760[], D_11F6E0[];
extern Rank D_11F668[];
extern int name_is_rude(void);

/* Puts the name into the rankings it belongs to. */
void name_entry_save(void)
{
    char buf[0x100];
    unsigned char i;

    for (i = 0; i < 3; i++) {
        if (i <= D_580B48)
            D_580B44[i] = D_B22B0[D_580B4C[i]].letter;
        else
            D_580B44[i] = ' ';
    }
    D_580B44[3] = ' ';
    D_580B42 = name_is_rude();
    if (D_580B42 != 0) {
        D_580B44[0] = 'F';
        D_580B44[1] = 'V';
        D_580B44[2] = '2';
        D_580B44[3] = ' ';
    }
    if (D_580B64 & 8) {
        D_11F760[D_580B41].value = D_580B6C;
        for (i = 0; i < 3; i++)
            D_11F760[D_580B41].name[i] = D_580B44[i];
    } else {
        if (D_580B64 & 2) {
            D_11F668[D_580B40].time = D_580B68;
            D_11F668[D_580B40].chara = D_580B41;
            for (i = 0; i < 3; i++)
                D_11F668[D_580B40].name[i] = D_580B44[i];
        }
        if (D_580B64 & 4) {
            D_11F6E0[D_580B41].value = D_580B68;
            for (i = 0; i < 3; i++)
                D_11F6E0[D_580B41].name[i] = D_580B44[i];
        }
    }
}
