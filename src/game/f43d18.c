/* FUNC 0x43D18 0x16C */
/* RODATA 0xA1580 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern MoveHead *D_B4368[];
extern unsigned short attack_hit_table_lookup(int);
extern FramesCmd *find_move_command(unsigned short, unsigned char);
extern int set_motion(unsigned short);

/* Whether the fighter goes on guarding: holds the motion at its frame, or takes the guard that fits
   the attack coming. */
int player_hold_guard(void)
{
    unsigned short id;
    short m, n;
    Player *t;
    FramesCmd *e;

    if ((g->mot_kind & 0x40000) && g->last_guarded_no == g->guarded_no) {
        m = g->motd_main;
        m--;
        if (m <= 0)
            m = 1;
        n = g->mot_coma;
        do {
            if (n > m)
                n = m;
            g->mot_coma = n;
            g->mot_comaf = n;
            return 1;
        } while (0);
    }
    if (g->en_flag >= 0) {
        t = g;
        g = g2;
        g2 = t;
        id = attack_hit_table_lookup(0);
        g2 = g;
        g = t;
        if (id != 0 && (D_B4368[id - 1]->status & 0x40000)) {
            e = find_move_command(id, 2);
            if (e != 0) {
                short k = g2->last_motd_main - g2->last_mot_coma;
                short l = e->first - 1;

                if (l >= k) {
                    set_motion(id);
                    return 1;
                }
            }
        }
    }
    return 0;
}
