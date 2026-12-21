/* FUNC 0x69574 0x144 */
#include "book.h"

extern unsigned char who_plays, match_no, survival_mode, ranking_place, ranking_chara, mode_request,
    sub_mode_request;
extern unsigned int ranking_entries, ranking_time, ranking_wins, game_time_copy, time_ranking_last;
extern int mode_timer;
extern Best best_times[], survival_records[];
extern unsigned char *player0_ptr, *player1_ptr;
extern void ranking_make_place(void);

/* Has the player a place in one of the rankings? Then the name entry is next, else GAME OVER. */
void name_entry_check(void)
{
    unsigned char *p;
    int n;
    unsigned int t;

    if (who_plays != 1)
        p = player1_ptr;
    else
        p = player0_ptr;
    n = p[0xB8];
    ranking_chara = n;
    ranking_entries = 0;
    if (survival_mode != 0) {
        t = match_no - 1;
        ranking_wins = t;
        if (survival_records[n].value < t)
            ranking_entries = 8;
    } else {
        t = game_time_copy;
        ranking_place = 0;
        ranking_time = t;
        if (t < best_times[n].value)
            ranking_entries = 4;
        if (t < time_ranking_last) {
            ranking_make_place();
            ranking_entries |= 2;
        }
    }
    if (ranking_entries != 0) {
        mode_request = 0xF;
        sub_mode_request = 0;
        mode_timer = 0x800;
    } else
        mode_request = 0x12;
}
