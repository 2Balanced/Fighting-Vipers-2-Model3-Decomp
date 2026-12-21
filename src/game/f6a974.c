/* FUNC 0x6A974 0x224 */
#include "book.h"
#include "letter.h"

extern signed char name_letter_no, name_letters[];
extern unsigned char entry_name[4], name_rude, ranking_chara, ranking_place;
extern const Letter D_B22B0[];
extern int ranking_entries, ranking_time, ranking_wins;
extern Best D_11F760[], D_11F6E0[];
extern Rank D_11F668[];
extern int name_is_rude(void);

/* Puts the name into the rankings it belongs to. */
void name_entry_save(void)
{
    char buf[0x100];
    unsigned char i;

    for (i = 0; i < 3; i++) {
        if (i <= name_letter_no)
            entry_name[i] = D_B22B0[name_letters[i]].letter;
        else
            entry_name[i] = ' ';
    }
    entry_name[3] = ' ';
    name_rude = name_is_rude();
    if (name_rude != 0) {
        entry_name[0] = 'F';
        entry_name[1] = 'V';
        entry_name[2] = '2';
        entry_name[3] = ' ';
    }
    if (ranking_entries & 8) {
        D_11F760[ranking_chara].value = ranking_wins;
        for (i = 0; i < 3; i++)
            D_11F760[ranking_chara].name[i] = entry_name[i];
    } else {
        if (ranking_entries & 2) {
            D_11F668[ranking_place].time = ranking_time;
            D_11F668[ranking_place].chara = ranking_chara;
            for (i = 0; i < 3; i++)
                D_11F668[ranking_place].name[i] = entry_name[i];
        }
        if (ranking_entries & 4) {
            D_11F6E0[ranking_chara].value = ranking_time;
            for (i = 0; i < 3; i++)
                D_11F6E0[ranking_chara].name[i] = entry_name[i];
        }
    }
}
