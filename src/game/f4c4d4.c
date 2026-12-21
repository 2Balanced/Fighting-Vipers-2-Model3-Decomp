/* FUNC 0x4C4D4 0x634 */
/* RODATA 0xA1D08 */
#include "camera.h"
#include "move.h"
#include "player.h"

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Camera *camera_ptr;
extern float coma_step;
extern Vec3 scratch_vec;
extern int set_motion_hurt(unsigned short);
extern void player_take_off(int, int);
extern void player_hits_wall(void);
extern OffsetCmd *find_move_command(unsigned short, unsigned char);
extern void rotate_2d_to_scratch(float, float, int);
extern void player_take_damage(short);
extern void *find_follow_up(unsigned char);

/* Go 60 % of the way only; when the player is already in place, take over
   the opponent's speed and stop here.
   The test around this in act_thrown_kind has the same code on both sides. It
   is needed because the original still had the value of coma_step in use when
   it got here: that changes which registers the block before gets. The two
   sides are merged again after that, and the test goes with them, so what it
   was can no longer be read from the code; the one below is a stand-in. */
#define EASE_IN() {               \
    x *= 0.6;                     \
    y *= 0.6;                     \
    z *= 0.6;                     \
    if (g->flag & 0x20000000) {     \
        g->spd.x = g2->old_spd.x;       \
        g->spd.y = g2->old_spd.y;       \
        g->spd.z = g2->old_spd.z;       \
        g->pos.x = g->pos.x + x;      \
        g->pos.y = y + g2->old_pos.y;   \
        g->pos.z = g->pos.z + z;      \
        return;                   \
    }                             \
    g->mot_coma = g->jump_land;            \
    g->mot_comaf = g->jump_land;            \
    g->mot_kind &= ~0x40080000;        \
}

/* The fighter who is thrown; no as in act_throw_kind. */
void act_thrown_kind(unsigned char no)
{
    int f = g->mot_kind;

    switch (g->step) {
    case 0:
        g->throwing = 0;
        set_motion_hurt(g->action.h[1]);
        switch (no) {
        case 1:
            g->wall_stop = 0;
            player_take_off(g->flag, g->mot_kind);
            break;
        case 2:
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
        case 0:
        case 3:
        case 4:
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
            g->acc.x = 0;
            g->acc.y = 0;
            g->acc.z = 0;
            break;
        }
        g->step = 1;
        g->flag |= 0x8000000;
        break;
    case 1:
        switch (no) {
        case 0:
        case 2:
        case 3:
        case 4:
            if (g->mot_coma < g->jump_land) {
                if (f & 0x8000000)
                    player_hits_wall();
                if (!(g2->last_mot_kind & 0x2000) && (f & 0x1000) && g->mot_coma <= g->escape_until) {
                    g->command_first.w = 0x1000000;
                    g->flag &= ~0x8000000;
                    if (g->motd_kind & 0x800) {
                        g->mov_yang = 0x8000;
                        f |= 0x2000000;
                    } else {
                        f &= ~0x2000000;
                    }
                    g->mot_kind = f;
                }
                return;
            }
            g->step = 2;
            g->flag &= ~0x10000000;
            break;
        case 1:
            {
                OffsetCmd *p = find_move_command(g->mot_num, 0x13);
                float x = g2->old_origin.x;
                float z = g2->old_origin.z;
                float y;
                int a, b;

                if (p != 0) {
                    x += p->pos.x;
                    z += p->pos.z;
                }
                rotate_2d_to_scratch(x, z, g2->last_yang);
                x = g2->old_pos.x - scratch_vec.x;
                z = g2->old_pos.z - scratch_vec.y;
                rotate_2d_to_scratch(g->mot_origin.x, g->mot_origin.z, (unsigned short)g->yang);
                x = x - (g->pos.x - scratch_vec.x);
                y = g->mot_origin.y - g2->old_origin.y;
                z = z - (g->pos.z - scratch_vec.y);
                x *= coma_step;
                y *= coma_step;
                z *= coma_step;
                if (f & 0x40000000) {
                    if (coma_step != x) {
                        EASE_IN();
                    } else {
                        EASE_IN();
                    }
                }
                a = g->flag;
                b = g2->last_flag;
                if ((a | b) & 0x20000000) {
                    if (a & b & 0x20000000) {
                        g->spd.x = g2->old_spd.x;
                        g->spd.y = g2->old_spd.y;
                        g->spd.z = g2->old_spd.z;
                        g->pos.x = g->pos.x + x;
                        g->pos.y = y + g2->old_pos.y;
                        g->pos.z = g->pos.z + z;
                        return;
                    }
                    if (!(a & 0x20000000)) {
                        g->step = 2;
                        g->mot_coma = g->jump_land;
                        g->mot_comaf = g->jump_land;
                        g->mot_kind &= ~0x80000;
                    }
                } else {
                    g->pos.x = g2->old_pos.x;
                    g->pos.y = g2->old_pos.y - g2->ypos_adjust + g->ypos_adjust;
                    g->pos.z = g2->old_pos.z;
                    g->yang = g2->last_yang;
                    g->step = 2;
                }
            }
            break;
        }
    case 2:
        {
            short n;

            if (g->get_on != 0)
                g->was_down = 1;
            if (no != 1) {
                if (g->flag & 0x20000000) {
                    g->mot_comaf = g->jump_land;
                    g->mot_coma = g->jump_land;
                    return;
                }
            } else {
                g->spd.x = 0;
                g->spd.z = 0;
                g2->spd.x = 0;
                g2->spd.z = 0;
            }
            f &= ~0x8000000;
            if (g->motd_kind & 0x20000) {
                f |= 0x20000;
                g->pos.y = 0;
            }
            g->mot_kind = f;
            n = (signed char)g->motd_damage;
            if (f & 0x20000) {
                unsigned char m = g->down_extra + n;

                g->down_extra = 0;
                m -= m >> 2;
                g->down_counter = m;
            } else {
                g->down_counter = 0;
                g->down_extra = 0;
            }
            if (n == 0) {
                if (!(f & 0x20000)) {
                    g->step = 3;
                    return;
                }
            } else {
                player_take_damage(n);
                camera_ptr->shake_y = 0.15f;
                if (!(f & 0x20000)) {
                    if (g->energy > 0) {
                        g->action.w = 0;
                        g->flag &= ~0x8000000;
                    } else if (find_follow_up(3) != 0) {
                        g->follow_kind = 3;
                        g->step = 3;
                    } else {
                        g->command_first.w = 0xA000371;
                    }
                    return;
                }
            }
            g->step = 3;
        }
    case 3:
        {
            int e;

            if (f & 0x20000)
                e = g->motd_leng;
            else
                e = g->motd_follow2;
            if (g->mot_coma >= e) {
                int h;

                g->throwing = 0;
                if (f & 0x20000) {
                    g->command_first.w = 0xB000000;
                } else if (no == 4 && (h = (unsigned short)g->next_move) != 0) {
                    if (h != 0x7FFF) {
                        g->throw_x = g->pos.x;
                        g->throw_z = g->pos.z;
                        g->throw_gx = g->gpos.x;
                        g->throw_gz = g->gpos.z;
                        g->action.b[1] = 0;
                        g->action.b[0] = 0x29;
                        g->action.h[1] = h;
                        g->step = 2;
                    }
                } else {
                    g->action.w = 0;
                    g->flag &= ~0x8000000;
                }
            }
        }
        break;
    }
}
