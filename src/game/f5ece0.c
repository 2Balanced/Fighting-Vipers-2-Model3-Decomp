/* FUNC 0x5ECE0 0x118 */
#include "camera.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");

extern Entry *entry1_ptr;
extern Entry *entry2_ptr;
extern Player *player0_ptr, *player1_ptr;
extern Camera *camera_ptr;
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
    if (entry1_ptr->flag & 7)
        entry_players = 1;
    if (entry2_ptr->flag & 7)
        entry_players |= 2;
    camera_ptr->cam_mode = 0;
    if (cur->no == 0)
        player0_ptr->pose_no = 0;
    else
        player1_ptr->pose_no = 0;
    cur->routine = entry_step;
    smooth_paused = 1;
    entry_init();
}
