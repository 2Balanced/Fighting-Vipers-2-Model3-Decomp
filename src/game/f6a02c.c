/* FUNC 0x6A02C 0x240 */
#include "book.h"
#include "letter.h"

extern signed char name_letter_no, name_letters[];
extern unsigned char ranking_chara, ranking_place;
extern const TurningLetter letter_models[];
extern int ranking_entries, ranking_time, ranking_wins;
extern Best survival_records[], best_times[];
extern Rank time_ranking[];

/* The older name entry: puts the name into the rankings. */
void name_cube_save(void)
{
    char buf[0x100];
    unsigned char i;

    if (ranking_entries & 8) {
        survival_records[ranking_chara].value = ranking_wins;
        for (i = 0; i < 4; i++) {
            if (i <= name_letter_no)
                survival_records[ranking_chara].name[i] = letter_models[name_letters[i]].letter;
            else
                survival_records[ranking_chara].name[i] = ' ';
        }
    } else {
        if (ranking_entries & 2) {
            time_ranking[ranking_place].time = ranking_time;
            time_ranking[ranking_place].chara = ranking_chara;
            for (i = 0; i < 4; i++) {
                if (i <= name_letter_no)
                    time_ranking[ranking_place].name[i] = letter_models[name_letters[i]].letter;
                else
                    time_ranking[ranking_place].name[i] = ' ';
            }
        }
        if (!(ranking_entries & 4))
            return;
        best_times[ranking_chara].value = ranking_time;
        for (i = 0; i < 4; i++) {
            if (i <= name_letter_no)
                best_times[ranking_chara].name[i] = letter_models[name_letters[i]].letter;
            else
                best_times[ranking_chara].name[i] = ' ';
        }
    }
    ranking_place = 0;
}
