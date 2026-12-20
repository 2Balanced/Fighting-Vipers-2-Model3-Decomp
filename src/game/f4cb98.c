/* FUNC 0x4CB98 0x144 */
/* RODATA 0xA1D28 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void act_throw_kind(int);

/* Action 22 (KAWASHI): turns the opponent's throw into an own one. */
void act_throw_reversal(void)
{
    unsigned short v;

    if (g2->action.b[0] != 0xD) {
        short a = g->action_time + 1;
        short b = a + (g->reversal_end - g2->last_mot_coma);
        short n;
        short lim = g->reversal_frame;

        if (b < 1)
            b = 1;
        n = (lim - 1) * a / b;
        g->mot_coma = n;
        g->mot_comaf = n;
        if (n < lim)
            return;
    }
    v = (signed char)g->motd_damage;
    g->step = 0;
    g->action.b[0] = 0xC;
    g->action.b[1] = 0;
    g->action.s[1] = 0;
    g->mot_coma = g->reversal_frame;
    g->mot_comaf = g->reversal_frame;
    g->mot_kind |= 0x2000;
    if (v != 0)
        v += (signed char)((signed char)g2->motd_damage >> 1);
    g2->motd_damage = v;
    act_throw_kind(3);
}
