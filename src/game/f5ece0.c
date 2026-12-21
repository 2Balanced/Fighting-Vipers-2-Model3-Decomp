/* FUNC 0x5ECE0 0x118 */
#include "camera.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");

extern Entry *D_75108;
extern Entry *D_7510C;
extern Player *D_7511C, *D_75120;
extern Camera *D_7515C;
extern unsigned char match_winner, who_plays, match_no, survival_mode;
extern unsigned char entry_players, smooth_paused;
extern int mode_timer;
extern void entry_step(void), entry_init(void);

/* Only 64 frames of victory if the computer wins the bonus stage. */
void shorten_lost_bonus(void)
{
    if (match_no == 8 && survival_mode == 0 && who_plays != 3) {
        if (who_plays == 1) {
            if (match_winner == 1)
                mode_timer = 0x40;
        } else {
            if (match_winner == 0)
                mode_timer = 0x40;
        }
    }
}

/* The tasks "entry1" and "entry2", first call: a player chooses a fighter. */
void entry_task(void)
{
    entry_players = 0;
    if (D_75108->flag & 7)
        entry_players = 1;
    if (D_7510C->flag & 7)
        entry_players |= 2;
    D_7515C->cam_mode = 0;
    if (cur->no == 0)
        D_7511C->pose_no = 0;
    else
        D_75120->pose_no = 0;
    cur->routine = entry_step;
    smooth_paused = 1;
    entry_init();
}
