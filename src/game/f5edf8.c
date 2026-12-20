/* FUNC 0x5EDF8 0x170 */
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Player *D_7511C, *D_75120;
extern int D_591D14, D_581408, D_3179CC, D_3179DC;
extern unsigned char D_58145E, D_120557;
extern int D_EE000[], D_EE040[], D_EE080[];
extern void entry_move_cursor(void), entry_note_time(void), entry_land_fighters(void), entry_check_done(void);
extern void random_fighters_reset(unsigned char);
extern void sound_play_game(int);

/* One frame of the choice of a fighter: cursor, costume, the button that decides, then the fighters
   on the ground. */
void entry_step(void)
{
    int b;
    int *p;

    if (!(D_591D14 & 0x4000000) && !(cur->flag & 0xA)) {
        b = cur->buttons;
        if (cur->no == 0) {
            g = D_7511C;
            g2 = D_75120;
            p = &D_3179CC;
        } else {
            g = D_75120;
            g2 = D_7511C;
            p = &D_3179DC;
        }
        if (!(cur->flag & 0x20)) {
            if (D_581408 > 0x5F)
                entry_move_cursor();
            if (b & 7) {
                if (b & 2)
                    g->pose_no = 2;
                else
                    g->pose_no = b & 1;
                if (*p & 2) {
                    D_58145E = 1;
                    random_fighters_reset(1);
                }
            }
            if ((b & 0xF) || D_581408 <= 0x3E) {
                entry_note_time();
                if (D_120557 == 3)
                    sound_play_game(D_EE080[g->chara]);
                else if (g->color == 0)
                    sound_play_game(D_EE000[g->chara]);
                else
                    sound_play_game(D_EE040[g->chara]);
                cur->flag |= 0x20;
            }
        }
    }
    entry_land_fighters();
    entry_check_done();
}
