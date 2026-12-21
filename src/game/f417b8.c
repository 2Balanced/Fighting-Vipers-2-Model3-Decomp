/* FUNC 0x417B8 0xF8 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");

extern int main_mode_mask, sub_mode_mask;
extern float stage_gravity;
extern float sin_angle(int);
extern float cos_angle(int);
extern void player_take_off(int, int);

/* Event 3: sets the fighter moving, with a speed over the floor, its angle, and the number of frames
   they rise (times gravity, that is the speed upwards). */
void event_push(short a, short b, PushEvent **pp)
{
    PushEvent *p;
    short v;
    float x, y, z;

    p = *pp;
    if (a == b && !(main_mode_mask & 0xC0000) && !(sub_mode_mask & 0x18000)) {
        v = -p->angle;
        if (g->flag & 0x2000000)
            v = -v;
        v += g->yang;
        x = p->speed * sin_angle(v);
        y = p->up * stage_gravity;
        z = p->speed * cos_angle(v);
        g->spd.x = x;
        g->spd.y = y;
        g->spd.z = z;
        player_take_off(g->flag, g->mot_kind);
    }
    p++;
    *pp = p;
}
