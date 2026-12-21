/* FUNC 0x5EDF8 0x170 */
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *player0_ptr, *player1_ptr;
extern int debug_switches, entry_timer, player_pads[];
extern unsigned char random_chara, country;
extern int choose_sounds[], choose_sounds_2[], choose_sounds_asia[];
extern void entry_move_cursor(void), entry_note_time(void), entry_land_fighters(void), entry_check_done(void);
extern void random_fighters_reset(unsigned char);
extern void sound_play_game(int);

/* One frame of the choice of a fighter: cursor, costume, the button that decides, then the fighters
   on the ground. */
void entry_step(void)
{
    int b;
    int *p;

    if (!(debug_switches & 0x4000000) && !(cur->flag & 0xA)) {
        b = cur->buttons;
        if (cur->no == 0) {
            g = player0_ptr;
            g2 = player1_ptr;
            p = &player_pads[0];
        } else {
            g = player1_ptr;
            g2 = player0_ptr;
            p = &player_pads[4];
        }
        if (!(cur->flag & 0x20)) {
            if (entry_timer > 0x5F)
                entry_move_cursor();
            if (b & 7) {
                if (b & 2)
                    g->pose_no = 2;
                else
                    g->pose_no = b & 1;
                if (*p & 2) {
                    random_chara = 1;
                    random_fighters_reset(1);
                }
            }
            if ((b & 0xF) || entry_timer <= 0x3E) {
                entry_note_time();
                if (country == 3)
                    sound_play_game(choose_sounds_asia[g->chara]);
                else if (g->color == 0)
                    sound_play_game(choose_sounds[g->chara]);
                else
                    sound_play_game(choose_sounds_2[g->chara]);
                cur->flag |= 0x20;
            }
        }
    }
    entry_land_fighters();
    entry_check_done();
}
