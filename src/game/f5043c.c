/* FUNC 0x5043C 0x98 */
/* RODATA 0xA2328 */
#include "player.h"

/* The name of the stance that the fighter's move leads to. */
void stance_name(Player *p, char **out)
{
    switch ((short)p->stance_to) {
    case 0:    *out = "TA_KAMAE"; return;
    case 0x80: *out = "SY_KAMAE"; return;
    case 3:    *out = "TA_GUARD"; return;
    case 0x83: *out = "SY_GUARD"; return;
    case 4:    *out = "DOWN"; return;
    default:   *out = "OTHER"; return;
    }
}
