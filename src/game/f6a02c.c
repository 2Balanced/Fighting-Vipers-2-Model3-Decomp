/* FUNC 0x6A02C 0x240 */
#include "book.h"
#include "letter.h"

extern signed char name_letter_no, name_letters[];
extern unsigned char ranking_chara, ranking_place;
extern const TurningLetter D_B2230[];
extern int ranking_entries, ranking_time, ranking_wins;
extern Best D_11F760[], D_11F6E0[];
extern Rank D_11F668[];

/* The older name entry: puts the name into the rankings. */
void name_cube_save(void)
{
    char buf[0x100];
    unsigned char i;

    if (ranking_entries & 8) {
        D_11F760[ranking_chara].value = ranking_wins;
        for (i = 0; i < 4; i++) {
            if (i <= name_letter_no)
                D_11F760[ranking_chara].name[i] = D_B2230[name_letters[i]].letter;
            else
                D_11F760[ranking_chara].name[i] = ' ';
        }
    } else {
        if (ranking_entries & 2) {
            D_11F668[ranking_place].time = ranking_time;
            D_11F668[ranking_place].chara = ranking_chara;
            for (i = 0; i < 4; i++) {
                if (i <= name_letter_no)
                    D_11F668[ranking_place].name[i] = D_B2230[name_letters[i]].letter;
                else
                    D_11F668[ranking_place].name[i] = ' ';
            }
        }
        if (!(ranking_entries & 4))
            return;
        D_11F6E0[ranking_chara].value = ranking_time;
        for (i = 0; i < 4; i++) {
            if (i <= name_letter_no)
                D_11F6E0[ranking_chara].name[i] = D_B2230[name_letters[i]].letter;
            else
                D_11F6E0[ranking_chara].name[i] = ' ';
        }
    }
    ranking_place = 0;
}
