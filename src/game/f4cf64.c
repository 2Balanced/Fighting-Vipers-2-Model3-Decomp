/* FUNC 0x4CF64 0xF0 */
/* RODATA 0xA1D30 */
#include "coli.h"
#include "move.h"
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern Coli *coli_ptr;
extern MoveCmd *find_move_command(int, int);
extern void play_char_sound_noted(int);

/* Action 33 (AIRZ_NAGE_TOUCH): an attack during a jump that becomes a throw when it hits. */
void act_air_touch_throw(void)
{
    if ((g->mot_kind & 0x40800000) == 0x800000) {
        if (g->flag & 0x20000000) {
            Coli *p = coli_ptr;
            if ((h->last_flag & 0x20000000) == 0 && (g->en_tnge_flag & 0x2000) != 0 && (p->coli_count_r + p->old_coli_count) != 0) {
                MoveCmd *q = find_move_command(g->mot_num, 0x16);
                if (q) {
                    g->command.b[0] = 0x26;
                    g->command.b[1] = 0;
                    g->command.s[1] = q->n + 0x4000;
                }
            }
        } else {
            int v = g->mot_kind & 0x20000;
            if (v) {
                g->action.w = 0x0A000000;
                g->step = 4;
            } else {
                play_char_sound_noted(1);
                g->action.w = v;
                g->spd.x = 0;
                g->spd.y = 0;
                g->spd.z = 0;
            }
        }
    }
}
