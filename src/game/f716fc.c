/* FUNC 0x716FC 0x100 */
/* RODATA 0xB4150 */
#include "player.h"
#include "stage.h"

extern unsigned char who_plays, match_no, survival_mode, survival_stage_no;
extern int rounds_to_win, cur_stage, stage_sounds;
extern unsigned char stage_no;

extern Player *player1_ptr, *player0_ptr;
extern Stage *stage_records[];

extern void foe_choose_costume(void);
extern void player_load_textures(int);

const unsigned char survival_charas[] = {
    1, 10, 5, 7, 11, 4, 6, 2, 0, 3, 8, 9, 1, 10, 5, 7, 11, 4, 6, 2, 0, 3, 8, 9, 14, 9, 1, 9,
    10, 9, 5, 9, 7, 9, 11, 9, 4, 9, 6, 9, 2, 9, 0, 9, 3, 9, 8, 9, 13, 12, 9, 9, 9, 9, 9, 9, 9,
    9, 9, 9, 0, 0, 0, 0,
};

/* The next match in the survival mode, by a list of its own. */
void survival_choose_match(void)
{
    Player *p;
    unsigned char idx;

    if (who_plays == 1)
        p = player1_ptr;
    else
        p = player0_ptr;
    idx = match_no;
    rounds_to_win = 1;
    stage_no = survival_stage_no;
    cur_stage = (int)&stage_records[survival_stage_no];
    stage_sounds = (int)stage_records[survival_stage_no]->sounds;

    p->chara = (idx <= 0x3A) ? survival_charas[idx - 1] : 9;
    foe_choose_costume();

    if (match_no == 1 || survival_mode == 2)
        player_load_textures(0);
    if (match_no == 1 || survival_mode == 1)
        player_load_textures(1);
}
