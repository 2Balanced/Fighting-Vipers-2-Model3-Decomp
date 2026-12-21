/* FUNC 0x717FC 0xEC */
/* RODATA 0xB41A0 */
#include "player.h"

register Player *g asm("r14");

extern float fabsf(float);
extern float length2(float, float);
extern short atan2_angle(float, float);
extern short angle_between(float, float, float, float);
extern unsigned char stage_no;
extern unsigned short light_xang, light_yang;

/* The direction of a fighter's shadow. In the stage ROOM_00 it points away from the middle of the
   ring, in TOWER and BUILDING towards it. */
void player_shadow_angles(void)
{
    switch (stage_no) {
    case 3:
        g->shadow_xang = atan2_angle(length2(g->gpos.x, g->gpos.z), 3.0f);
        g->shadow_yang = angle_between(g->gpos.x, g->gpos.z, 0.0f, 0.0f);
        break;
    case 10:
    case 11:
        g->shadow_xang = atan2_angle(length2(fabsf(g->gpos.x), fabsf(g->gpos.z)), 5.0f);
        g->shadow_yang = angle_between(0.0f, 0.0f, g->gpos.x, g->gpos.z);
        break;
    default:
        g->shadow_xang = light_xang;
        g->shadow_yang = light_yang;
        break;
    }
}
