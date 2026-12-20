/* FUNC 0x492DC 0x88 */
/* RODATA 0xA1B20 */
#include "player.h"

register Player *g14 asm("r14");
register Player *g15 asm("r15");

/* Moves the motion on faster, so that it is over when the opponent's attack strikes. */
void player_hurry_motion(void)
{
    if (g15->last_mot_kind & 0x800000) {
        short a = g14->motd_leng;
        short b = g14->mot_coma;
        short range = (short)(g15->last_motd_main - g15->last_mot_coma);
        if (b < a) {
            if (range > 1) {
                a = b + (short)(a - b) / (range - 1);
            }
            g14->mot_comaf = (float)a;
            g14->mot_coma = a;
        }
    }
}
