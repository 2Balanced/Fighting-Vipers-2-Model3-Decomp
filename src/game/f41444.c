/* FUNC 0x41444 0x2A0 */
/* RODATA 0xA1530 */
#include "player.h"

register Player *g asm("r14");

extern unsigned int main_mode_mask, sub_mode_mask;

extern void set_motion(unsigned short);
extern void motion_get_origin(void *, float);
extern void run_events(short);
extern void rotate_2d_to(float, float, unsigned short, Vec2 *);

/* One frame of the running motion: goes on with the next move at its end, finds where the body is,
   goes through the phases of the move and runs its events. */
void player_run_motion(void)
{
    Vec2 v;
    unsigned int f, h;
    int m;
    short t;
    unsigned char st;
    float x, z;

    if (g->mot_coma > g->motd_leng) {
        unsigned short n = g->next_move;

        if (n == 0) {
            g->mot_kind &= 0x7FFFFFFF;
            g->mot_kind &= ~0x80000;
            return;
        }
        if (n == 0x7FFF) {
            g->mot_coma = 1;
            g->next_event = g->events;
            g->mot_comaf = 1.0f;
        } else {
            g->script = 0;
            set_motion(n);
        }
    }
    motion_get_origin(g->nodes, g->mot_comaf * (1.0 / 30.0));
    st = g->phase;
    f = g->mot_kind;
    t = g->mot_coma;
    switch (st) {
    case 1:
        if (t < g->motd_main)
            break;
        f &= ~0x40000000;
        g->phase = ++st;
    case 2:
        if (t < g->motd_follow1)
            break;
        if (f & 0x2000)
            f &= ~0x800000;
        else
            f &= ~0x808000;
        f |= 0x20000000;
        g->phase = ++st;
        g->chance_on = 0;
        g->hit_script_on = 0;
    case 3:
        if ((f & 0x8080000) && g->free_frame > 0) {
            if (t >= g->free_frame)
                f &= 0x7FFFFFFF;
        }
        {
            int e = g->motd_follow2;

            if (e != -1 && t >= e) {
                g->phase = ++st;
                f &= ~0x80080000;
                g->mot_kind2 &= ~0x4000;
            }
        }
        break;
    case 0:
    case 4:
        break;
    }
    g->mot_kind = f;
    run_events(t);
    h = g->mot_kind;
    m = g->motd_kind;
    if (h & 0x800) {
        h &= ~0x800;
        if ((main_mode_mask & 0xC0000) == 0 && (sub_mode_mask & 0x18000) == 0) {
            g->yang ^= 0x8000;
            g->no_revise = g->yang;
        }
    }
    if (m & 0x1000000)
        h |= 0x4000000;
    if (h & 0x1000000) {
        rotate_2d_to(g->mot_origin.x, g->mot_origin.z, g->yang, &v);
        x = g->gpos.x - v.x;
        z = g->gpos.z - v.y;
        h &= ~0x1000000;
        g->pos.x = x;
        g->pos.z = z;
    }
    if (g->flag & 0x80000) {
        h |= 0x80000000;
        g->flag &= ~0x80000;
    }
    g->mot_kind = h;
}
