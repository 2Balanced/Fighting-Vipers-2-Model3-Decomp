/* FUNC 0x49098 0xA4 */
/* RODATA 0xA1B10 */
#include "player.h"

register Player *g asm("r14");

extern void set_motion(unsigned short);

/* Starts a motion as far on as the last one was. */
void set_motion_keep_phase(unsigned short n)
{
    short was28, was5E;

    was28 = g->motd_leng;
    was5E = g->mot_coma;
    if (g->motd_kind & 0x800000) {
        set_motion(n);
    } else {
        g->mot_kind |= 0x4000000;
        set_motion(n);
        g->mot_coma = g->motd_leng * was5E / was28;
        g->mot_comaf = g->mot_coma;
    }
}
