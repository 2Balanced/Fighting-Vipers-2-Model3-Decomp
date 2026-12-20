/* FUNC 0x57310 0xE4 */
/* RODATA 0xB0E98 */
#include "player.h"

extern unsigned char D_58FD9F;
extern int find_obstacle(float, float);
extern int find_breakable(float, float);

/* A fighter flying outside the arena: what stops them, and what they knock down. */
void player_meet_obstacles(Player *o)
{
    int st = 0xA00036C;
    float x, z;

    x = o->gpos.x + o->spd.x * 2.0;
    z = o->gpos.z + o->spd.z * 2.0;
    if (o->flag & 8)
        return;
    if (find_obstacle(x, z) >= 0) {
        if (D_58FD9F == 5) {
            o->spd.x = 0.0f;
            o->spd.z = 0.0f;
        } else {
            o->command_first.w = st;
            o->flag |= 8;
            o->blow_spd.x = 0.0f;
            o->blow_spd.z = 0.0f;
        }
    }
    o->struck_thing = find_breakable(x, z);
}
