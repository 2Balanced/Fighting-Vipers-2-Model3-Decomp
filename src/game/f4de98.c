/* FUNC 0x4DE98 0x5F8 */
/* RODATA 0xA1E00 */
#include "camera.h"
#include "player.h"

typedef float Mat[12];

register int *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern Camera *camera_ptr;
extern int main_mode_mask, sub_mode_mask;
extern const Vec3 chest_axes[2], foot_axes[2];
extern void player_find_ground(void), mtx_push(void), mtx_pos_clear(void), mtx_pop(void),
    player_landing_check(void);
extern void mtx_load(float *);
extern int facing_of_axes(const Vec3 *, Vec3 *);
extern int atan2_angle(float, float);
extern short frames_to_land(float);
extern short frames_until_free(signed char);
extern short frames_on_ground(short);

/* Where the body faces, what it stands on, how long until it lands, and how many frames the fighter
   can't act for. */
void player_set_state(void)
{
    int s, f;
    short a, b, d, t, v;
    signed char n;

    player_find_ground();
    s = g->flag;
    f = g->mot_kind;
    if (g->phase == 4) {
        g->phase = 0;
        if (f & 0x10000) {
            g->nagerenai = 6;
            g2->nagerenai = 6;
            f &= ~0x10000;
        }
    }
    if ((((f & 0x400) << 15) ^ s) & 0x2000000)
        s |= 0x200000;
    else
        s &= ~0x200000;
    g->old_parts_on = g->parts_on;
    g->parts_on = g->parts_on_ring | g->parts_on_ground;
    if (!(main_mode_mask & 0x1000000) || !(sub_mode_mask & 0x18000)) {
        g->old_get_on = g->get_on;
        g->get_on = g->on_ring | g->on_ground;
    }
    if (!(f & 0x2028000)) {
        g->gyang = g->yang;
    } else {
        float x1, y1, z1, x2, y2, z2, gx, gy, gz;

        mtx_push();
        mtx_load(g->mtx[0][1]);
        mtx_pos_clear();
        a = facing_of_axes(chest_axes, &g->chest_front);
        mtx_load(g->mtx[0][22]);
        mtx_pos_clear();
        b = facing_of_axes(foot_axes, 0);
        mtx_load(g->mtx[0][17]);
        mtx_pos_clear();
        t = facing_of_axes(foot_axes, 0);
        g->chest_yang = a;
        g->foot_l_yang = b;
        a = t;
        g->foot_r_yang = a;
        mtx_pop();
        y1 = g->mtx[0][22][10];
        gx = g->gpos.x;
        gy = g->gpos.y;
        gz = g->gpos.z;
        x1 = g->mtx[0][22][9];
        z1 = g->mtx[0][22][11];
        x2 = g->mtx[0][17][9];
        y2 = g->mtx[0][17][10];
        z2 = g->mtx[0][17][11];
        n = 0;
        if ((float)__builtin_fabs(y1 - gy) <= 0.4)
            n = 1;
        if ((float)__builtin_fabs(y2 - gy) <= 0.4)
            n += 2;
        if (n != 0) {
            if (n == 3) {
                x2 += x1;
                z2 += z1;
                x2 *= 0.5;
                z2 *= 0.5;
                n = 1;
            } else if (!(f & 0x28000)) {
                n = 0;
            } else {
                if (n != 2) {
                    x2 = x1;
                    z2 = z1;
                }
                n = 1;
            }
        }
        if (n != 0) {
            float dx = x2 - gx;

            t = atan2_angle(gz - z2, dx);
            g->feet_yang = t;
            a = 0;
            if (g->chest_front.y < 0.0)
                a = -0x8000;
            z2 -= gz;
            if (g->chest_up.x * dx + g->chest_up.z * z2 >= 0.0)
                a ^= 0x8000;
            if (f & 0x28000) {
                if (a < 0)
                    f |= 0x100;
                else
                    f &= ~0x100;
            }
            a += t;
        } else {
            a = b + ((unsigned short)(a - b) >> 1);
        }
        g->gyang = a;
    }
    g->mot_kind = f;
    g->flag = s;
    g->land_time = frames_to_land(g->land_height);
    player_landing_check();
    s = g->flag;
    f = g->mot_kind;
    d = camera_ptr->yang;
    if ((f & 0x20001000) == 0x1000)
        d += g->gyang;
    else
        d += g->act_yang;
    if (d < 0)
        s |= 0x40000000;
    else
        s &= ~0x40000000;
    if (s & 1) {
        int w = g->attk_bits;
        int m = 0;

        if (f & 0x800000) {
            switch (g->attk_point) {
            case 0: case 7: case 8:
                m |= 0x20000000;
            case 1: case 3:
                if (!(w & 0x800000))
                    m |= 0x80000000;
                break;
            case 4:
                if (!(w & 0x800000)) {
                    m |= 0x80000000;
                    m |= 0x40000000;
                }
                break;
            case 2: case 5: case 6: case 9:
                m |= 0x10000000;
                if (!(w & 0x800000))
                    m |= 0x40000000;
                break;
            }
            if (m == 0)
                m |= 0x10000;
        }
        g->attk_guard = m;
    }
    s &= ~0x400000;
    if (!(s & 0x4000000)) {
        if (g->fall_from != 0) {
            if (g->fall_from < g->mot_coma) {
                if (g->fall_least < g->land_time)
                    s |= 0x400000;
            }
        }
    }
    v = g->down_counter;
    g->free_kind = 0;
    if (v == 0) {
        if (g->action.b[0] == 0x1A) {
            short p = g->mot_coma;
            short lo = g->cancel_first;
            short hi = g->cancel_back;

            if (lo == 0 || lo <= p) {
                g->free_kind = 7;
                v = p - hi;
            } else {
                g->free_kind = 6;
                v = lo * 2 - p - hi;
            }
        } else if (f & 0x1000) {
            v = frames_until_free(0);
        } else if (g->mot_kind2 & 0x2000) {
            g->free_kind = 0xD;
        } else if (s & 0x8000000) {
            v = frames_until_free(1);
        } else if (f & 0x10000) {
            v = frames_until_free(1);
        } else if (f & 0x8000) {
        } else if (f & 0x800A0000) {
            v = frames_until_free(1);
        } else {
            g->free_kind = 0xA;
        }
    } else {
        g->free_kind = 1;
        if (v < 0)
            v = 0;
        if (f & 0x8000) {
            if (f & 0x400000)
                g->free_kind = 2;
            else
                v = frames_on_ground(v);
        } else if (f & 0x20000) {
            v = frames_on_ground(v);
        }
    }
    if (v < 0)
        v = 0;
    g->free_in = v;
    g->mot_kind = f;
    g->flag = s;
}
