/* FUNC 0x4A8F8 0x5D4 */
/* RODATA 0xA1BE8 */
#include "coli.h"
#include "moves.h"
#include "player.h"

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Coli *coli_ptr;
extern Vec3 scratch_vec;
extern float stage_gravity;
extern unsigned char board_switches;
extern const WallJump wall_jumps[16];
extern int set_motion(unsigned short);
extern void F_4B35C(void), wall_jump_climb(void), wall_jump_aim(void);
extern void wall_jump_leave(short, float);
extern unsigned char wall_jump_set_height(short);
extern short frames_to_land(float);
extern void rotate_2d_to_scratch(float, float, int);

/* A jump that touches a wall goes on from there: the triangle jump (sankaku). */
void jump_off_wall(void)
{
    int f = g->sankaku_stat;
    int m, n;
    short k;
    float x, z, ax, az, lim;

    switch (g->sankaku_step) {
    case 0:
        if (g->touch == 0 || (g->touch & coli_ptr->wall_break))
            break;
        if (g->motd_kind & 0x82B000)
            break;
        if (g->land_time <= 1)
            break;
        if (g->action_arg & 0x800000) {
            if (g->mot_coma >= g->jump_off + 30.0) {
                if (g->action_arg & 0x400000) {
                    g->action_arg |= 0x2000000;
                    g->action_arg &= ~0x400000;
                } else {
                    set_motion(0x5B4);
                }
                g->sankaku_step = 4;
                g->mot_kind2 &= ~0x10;
                g->sankaku_time = g->jump_off;
                g->sankaku_stat |= 0x100;
                g->action_arg &= ~0x800000;
            }
            break;
        }
        if (g->gpos.y < 1.4)
            break;
        if (!(f & 1) && !(g->action_arg & 0x1000000))
            break;
        if (f & 0x80000) {
            if (!(f & 1))
                break;
        }
        x = g->spd.x;
        z = g->spd.z;
        lim = 0.04f;
        ax = __builtin_fabs(x);
        az = __builtin_fabs(z);
        if (ax > az) {
            if (ax > lim) {
                z *= lim / ax;
                if (x < 0)
                    x = -lim;
                else
                    x = lim;
                if (board_switches & 0x80) {
                    if (z > lim)
                        while (1) ;
                }
            }
        } else {
            if (az > lim) {
                x *= lim / az;
                if (z < 0)
                    z = -lim;
                else
                    z = lim;
                if (board_switches & 0x80) {
                    if (x > lim)
                        while (1) ;
                }
            }
        }
        g->spd.x = x;
        g->spd.z = z;
        n = g->action_arg;
        if (n & 0x1000000) {
            n &= ~0x1000000;
            g->action_arg = n;
            set_motion(g->action.h[1]);
            F_4B35C();
            f |= 0x8000;
            g->sankaku_stat = f;
            g->sankaku_spd.x = g->spd.x;
            g->sankaku_spd.y = g->spd.y;
            g->sankaku_spd.z = g->spd.z;
            wall_jump_climb();
        } else {
            f |= 0x108000;
            m = g->mot_kind2;
            if (f & 0x200)
                set_motion(0x4F3);
            else
                set_motion(0x4CA);
            if (m & 0x1000)
                g->mot_kind2 |= 0x1000;
            g->sankaku_time = 6;
            g->sankaku_spd.x = g->spd.x;
            g->sankaku_spd.y = g->spd.y;
            g->sankaku_spd.z = g->spd.z;
            g->sankaku_stat = f;
            g->sankaku_step = 1;
            g->sankaku_stat = f;
            g->spd.x = 0;
            g->spd.y = 0;
            g->spd.z = 0;
        }
        break;
    case 1:
        if (g->sankaku_time != 0) {
            n = g->action_arg;
            if (n & 0x1000000) {
                n &= ~0x1000000;
                g->action_arg = n;
                set_motion(0x5B3);
                f |= 0x8000;
                g->sankaku_stat = f;
                g->sankaku_spd.x = g->spd.x;
                g->sankaku_spd.y = g->spd.y;
                g->sankaku_spd.z = g->spd.z;
                wall_jump_climb();
            }
        } else {
            short no;
            float s;

            g->sankaku_step = 5;
            g->mot_kind2 &= ~0x10;
            g->sankaku_stat &= ~0x100000;
            s = wall_jumps[f & 0xF].speed;
            no = wall_jumps[f & 0xF].frame;
            if (!(f & 0x1000)) {
                wall_jump_leave(no, s);
            } else if (no < 0) {
                wall_jump_leave(no, s);
            } else if (wall_jump_set_height(no) == 0) {
                g->spd.y = 0.03f;
                g->spd.x = 0;
                g->spd.z = 0;
            } else {
                wall_jump_aim();
            }
        }
        break;
    case 2:
        break;
    case 3:
        if (g->sankaku_time != 0) {
            float a, b, c, u;

            rotate_2d_to_scratch(g->mot_origin.x, g->mot_origin.z, (unsigned short)g->yang);
            u = g->mot_comaf > g->motd_follow1 ? g->motd_follow1 : g->mot_comaf;
            a = g->sankaku_pos.x;
            b = g->sankaku_pos.y;
            c = g->sankaku_pos.z;
            a += scratch_vec.x;
            c += scratch_vec.y;
            b += g->sankaku_up * u;
            g->pos.x = a;
            g->pos.y = b;
            g->pos.z = c;
        } else {
            set_motion(0x5B4);
            g->sankaku_step = 4;
            g->sankaku_time = g->jump_off;
        }
        break;
    case 4:
        if (g->action_arg & 0x2000000) {
            set_motion(g->action.h[1]);
            g->gravity = stage_gravity;
            g->ground_y = 0;
            g->spd.y = stage_gravity * 3.0f * g->jump_weight;
            k = frames_to_land(g->land_height);
            g->air_time = (k - 3) * 2;
            g->sankaku_step = 5;
            g->sankaku_time = 0;
            f &= ~0x100;
            g->sankaku_stat = f;
            g->land_time = k;
            g->acc.y = 0;
            g->mot_kind2 &= ~0x10;
            g->action_arg &= ~0x2000000;
            wall_jump_aim();
        } else if (g->sankaku_time == 0) {
            g->spd.y = 0.06f;
            g->ground_y = 0;
            k = frames_to_land(g->land_height);
            g->air_time = k * 2;
            f &= ~0x100;
            g->sankaku_stat = f;
            g->land_time = k;
            g->sankaku_step = 5;
            g->mot_kind2 &= ~0x10;
            wall_jump_aim();
        }
        break;
    case 5:
        break;
    }
}
