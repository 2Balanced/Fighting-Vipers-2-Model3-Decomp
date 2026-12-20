/* FUNC 0x4913C 0xB4 */
/* RODATA 0xA1B18 */
#include "player.h"

register Player *g asm("r14");

extern void set_motion(unsigned short);

/* Starts a motion that goes the other way, as far from its beginning as the last one was from its
   end. */
void set_motion_turn_phase(unsigned short n)
{
    short was28, d;

    d = g->mot_coma;
    was28 = g->motd_leng;
    d = was28 - d + 2;
    if (g->motd_kind & 0x800000) {
        set_motion(n);
    } else {
        g->mot_kind |= 0x4000000;
        set_motion(n);
        g->mot_coma = g->motd_leng * d / was28;
        g->mot_comaf = g->mot_coma;
    }
}
