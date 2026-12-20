/* FUNC 0x4B144 0x12C */
/* RODATA 0xA1C58 */
#include "player.h"
#include "ppc.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

/* Sets the speed so that the fighter lands close to the opponent. */
void aim_speed_at_foe(void)
{
    float x = g2->old_gpos.x - g->gpos.x;
    float z = g2->old_gpos.z - g->gpos.z;
    float d, k;
    int n;

    if (x == 0.0 && z == 0.0)
        z = 1.0f;
    d = g->en_dist;
    n = g->land_time;
    if (n <= 0)
        n = 1;
    k = RSQRTE(x * x + z * z);
    x *= k;
    z *= k;
    if (d >= 5.0)
        d = 5.0f;
    d = d - 0.7;
    if (d <= 0.0)
        d = 0;
    x *= d;
    x /= n;
    z *= d;
    z /= n;
    g->spd.x = x;
    g->spd.z = z;
}
