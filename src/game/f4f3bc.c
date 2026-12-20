/* FUNC 0x4F3BC 0xA0 */
/* RODATA 0xA1EA8 */
#include "player.h"

register Player *g14 asm("r14");
register Player *g15 asm("r15");

/* Notes the kind of blow (blow_kind) when the opponent, straight ahead, begins an attack: the further
   away, the fewer of its bits. As the test of the angles stands, that is only if they have turned
   their back. */
void set_foe_blow_kind(int a, int b, short c, double d)
{
    short s;
    int v;

    if ((b & 0x800000) == 0) return;
    if ((b & 0x40000000) == 0) return;
    if ((a & 0x800000) == 0) return;

    s = c - g15->last_act_yang;
    if (s > 0x1554) return;
    if (s < -0x1554) return;

    v = g15->blow_kind & 0xC0FFFF00;
    if (d > 1.6) {
        v &= 0xFFF7FFFF;
        if (d > 1.8) {
            v &= 0xFFCBF5FF;
            if (d > 2.0)
                v &= 0xFFFCCFFF;
        }
    }
    g14->en_blow_kind = v;
}
