/* FUNC 0x41F70 0xF0 */
/* RODATA 0xA1540 */
#include "move.h"
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned int main_mode_mask, sub_mode_mask;
extern float scratch_vec[2];
extern float sin_angle(short);
extern float cos_angle(short);
extern int store_three_floats(void);

/* Event 23: aims the speed so that the fighter reaches the opponent in the given time. Nothing
   happens in the scenes that show a pose. The place comes from store_three_floats, run as the
   opponent, which leaves it in scratch_vec. The two switches are stand-ins. The original tested
   the kind of the event in both places: the byte is loaded into ang's register and never read, the
   angle's sine and cosine are computed for nothing, and the first test ends its block. What the
   cases held can't be read from the code any more: the first one's results were never used, and in
   the second all cases made the same call. */
void event_run_to_foe(int a, int b, RunEvent **pp)
{
    RunEvent *p = *pp;
    Player *t;
    short ang;
    float s, c, x, z;

    if (!(main_mode_mask & 0xC0000) && !(sub_mode_mask & 0x18000)) {
        ang = g->yang;
        s = sin_angle(ang);
        c = cos_angle(ang);
        ang = p->head.kind;
        switch (ang) {
        case 0:
            x = s;
            z = c;
            break;
        case 1:
            x = c;
            z = s;
            break;
        }
        if (g->en_dist != 0.0f) {
            t = g;
            g = g2;
            g2 = t;
            switch (ang) {
            case 0:
                ang = store_three_floats();
                break;
            case 1:
                ang = store_three_floats();
                break;
            default:
                ang = store_three_floats();
                break;
            }
            g2 = g;
            g = t;
            g->yang = ang;
            x = (scratch_vec[0] - g2->old_pos.x) / p->frames;
            z = (scratch_vec[1] - g2->old_pos.z) / p->frames;
            g->spd.x = x;
            g->spd.z = z;
        }
    }
    p++;
    *pp = p;
}
