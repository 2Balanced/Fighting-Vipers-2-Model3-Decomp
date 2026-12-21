/* FUNC 0x4DDDC 0x17E8 */
/* RODATA 0xA1DC8 */
/* DATA 0x2749E0 */

/* What each fighter knows about the other */

#include "player.h"
#include "vec.h"
#include "camera.h"
#include "move.h"

register int *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef float Mat[12];

extern unsigned int debug_switches, main_mode_mask, sub_mode_mask;
extern Player *player0_ptr, *player1_ptr;
extern Camera *camera_ptr;
extern Vec3 scratch_vec;
extern float reendir_gnd, facing_dist, foe_run_dist, recalc_dist, reendir_air;
extern int mot_test_first, mot_test_count;

extern void player_find_ground(void);
extern void mtx_push(void);
extern void mtx_pos_clear(void);
extern void mtx_pop(void);
extern void player_landing_check(void);
extern void mtx_load(float *);
extern short frames_to_land(float);
extern void xform_point_to_scratch(float, float, float);
extern float sqrt_fast(float);
extern ThrowCmd *find_move_command(unsigned short, int);
extern void player_touch_down(int, int);
extern int atan2_angle(float, float);

void player_set_state(void);
void player_set_foe_info(void);
short frames_until_free(signed char);
short frames_on_ground(short);
int facing_flags(int, short);
int foe_lying_flag(int, int);
void set_answer_info(void);
void start_answer_throw(void);
void set_throw_flags(int, int, int, short);
void set_air_throw_flags(int, int, int, short);
int throw_direction(int, int, short, short, short);
int wall_throw_flags(int, int, int);
int facing_of_axes(Vec3 *p, Vec3 *out);
void set_foe_blow_kind(int a, int b, short c, double d);
int throw_side(int a, int b, int c, short d, short e);
int wall_in_direction(int a, signed char *out, int b, int c, unsigned int d, float f);

float wal_gu_gen = 0.7;

/* Which way a body that flies or lies is facing

   player_set_state cannot tell it from the direction of the steps then, so it looks at the
   chest and at both feet. Each table has the two axes of that part of the body that are asked,
   the second when the first one points up or down. */

const Vec3 chest_axes[] = {
    {0, -1.0},
    {1.0},
};

const Vec3 foot_axes[] = {
    {0, 0, 1.0},
    {0, 1.0},
};

const signed char free_kinds[][3] = {
    {4, 12, 5},
    {8, 8, 9},
};

/* The task "get_game_info": works out for both fighters where they are and what they could do. */
void get_game_info(void)
{
    if (!(debug_switches & 0x4000000) && !(main_mode_mask & 0xC00000)
        && (!(main_mode_mask & 0x1000000) || !(sub_mode_mask & 0x1000))) {
        if (player0_ptr->flag & 1) {
            if (player1_ptr->flag & 1) {
                g = player0_ptr;
                g2 = player1_ptr;
                player_set_state();
                g = player1_ptr;
                g2 = player0_ptr;
                player_set_state();
                g = player0_ptr;
                g2 = player1_ptr;
                player_set_foe_info();
                g = player1_ptr;
                g2 = player0_ptr;
                player_set_foe_info();
            }
        }
    }
}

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

/* The direction in which a part of the body faces, with its matrix loaded: where the first of the two
   axes at p points, or the second if the first one points up or down. out gets both, turned. */
int facing_of_axes(Vec3 *p, Vec3 *out)
{
    float ax, ay, az, bx, by, bz;
    short base, r;

    xform_point_to_scratch(p[0].x, p[0].y, p[0].z);
    ax = scratch_vec.x;
    ay = scratch_vec.y;
    az = scratch_vec.z;
    xform_point_to_scratch(p[1].x, p[1].y, p[1].z);
    bx = scratch_vec.x;
    by = scratch_vec.y;
    bz = scratch_vec.z;
    if (out) {
        out[0].x = ax;
        out[0].y = ay;
        out[0].z = az;
        out[1].x = bx;
        out[1].y = by;
        out[1].z = bz;
    }
    base = 0;
    if (ay > 0.7) {
        base = -0x8000;
        r = atan2_angle(bz, -bx);
    } else if (ay < -0.7) {
        r = atan2_angle(bz, -bx);
    } else {
        r = atan2_angle(az, -ax);
        if (by < 0.0f)
            base = -0x8000;
    }
    return (short)(base + r);
}

/* Adds the rest of the motion to the frames x on the ground. */
short frames_on_ground(short x)
{
    unsigned short a = g->motd_follow2;
    unsigned short b = g->mot_coma;

    g->free_kind = 3;
    return x + (a - b);
}

/* How many frames are left until the fighter can act. */
short frames_until_free(signed char idx)
{
    int a, b;
    short r, t;
    signed char v;

    a = g->motd_follow2;
    b = g->motd_leng;
    r = 0;
    if (a <= 0)
        a = b;
    else if (a > b)
        a = b;
    b = g->mot_coma;
    v = free_kinds[idx][0];
    if (b <= a) {
        r = a - b;
        if (g->mot_kind & 0x20000) {
            v = free_kinds[idx][2];
            if (idx != 0)
                t = g->down_extra + g->down_counter;
            else
                t = g->down_extra + (signed char)g->motd_damage;
            r += t;
        } else
            v = free_kinds[idx][1];
    }
    g->free_kind = v;
    return r;
}

/* Where the opponent is, seen from the fighter, and what can be done to the other one. */
void player_set_foe_info(void)
{
    float dist;
    float x1 = g->gpos.x;
    float z1 = g->gpos.z;
    float x2 = g2->gpos.x;
    float z2 = g2->gpos.z;
    unsigned int s1 = g->flag;
    unsigned int s2 = g2->flag;
    unsigned int f1 = g->mot_kind;
    unsigned int f2 = g2->mot_kind;
    int r = 0;
    short ang;
    float d = (x2 - x1) * (x2 - x1) + (z2 - z1) * (z2 - z1);

    if (d > recalc_dist)
        g->en_dist = dist = sqrt_fast(d);
    ang = -atan2_angle(z1 - z2, x1 - x2);
    if ((f1 ^ f2) & 0x8000000) {
        if (dist >= reendir_air)
            g->en_dir_yang = ang;
    } else {
        if (dist >= reendir_gnd)
            g->en_dir_yang = ang;
    }
    if (dist >= facing_dist || !((f1 | f2) & 0x8000000))
        r = facing_flags(r, ang);
    else
        r |= g->en_flag & 0xC0800000;
    if (f2 & 0x8000) {
        if (f2 & 0x100)
            r |= 0x4000000;
        if (!(r & 0x40000000))
            r |= 0x2000000;
    }
    r = foe_lying_flag(r, f2);
    ((void (*)(int, int, short, float))set_foe_blow_kind)(r, f2, ang, dist);
    set_answer_info();
    if ((((g->en_blow_kind & 0x80000000) >> 10) ^ s1) & 0x200000)
        r |= 0x10000000;
    if (g2->mot_kind & 0x8000000)
        r |= 0x20000000;
    else if (r < 0)
        r |= 0x20000000;
    else if (g->en_dist > foe_run_dist) {
        if (g->coli_touch == 0)
            r |= 0x20000000;
    }
    if ((((s1 ^ s2) >> 15) ^ f1 ^ f2) & 0x400)
        r |= 0x8000000;
    if (g->action.b[0] == 0x14 && g->mot_coma == g->motd_follow1 - 1 && dist <= 1.4)
        start_answer_throw();
    g->en_flag = r;
    if (g2->mot_kind & 1) {
        g->en_nage_flag = g->en_tnge_flag = 0;
    } else {
        set_throw_flags(r, f2, s2, ang);
        set_air_throw_flags(r, f2, s2, ang);
    }
}

/* Sets in a (en_flag): the opponent is behind (0x80000000) or straight ahead (0x800000), and looks
   away (0x40000000). */
int facing_flags(int a, short b)
{
    short v, w;
    unsigned short x;

    v = g->act_yang;
    w = g2->act_yang;
    if ((g->mot_kind & 0x8000) || ((g->mot_kind & 0x20100) == 0x20100))
        v = g->gyang;

    x = b - v - 0x555d;
    if (x <= 0x554e)
        a |= 0x80000000;

    if ((short)(b - w + 0x4000) >= 0)
        a |= 0x40000000;

    x = v - b + 0x1553;
    if (x <= 0x2aa6)
        a |= 0x800000;

    return a;
}

/* Whether the opponent lies on the ground or is about to. */
int foe_lying_flag(int a, int b)
{
    if (b & 0x810000)
        return a;
    if (b & 0x8000)
        return a | 0x1000000;
    if (b & 0x80000)
        return a;
    if (!(b & 0x20000))
        return a;
    if (!(b & 0x8000000))
        return a | 0x1000000;
    if (g->land_time == 0)
        return a | 0x1000000;
    return a;
}

/* Which throws are possible now, by direction, distance and what the opponent does. */
void set_throw_flags(int a, int b, int c, short d)
{
    short x, y;
    int r, n, m, t, w, w2;
    float z, lim, ofs;

    if (b & 0x8010040) {
        g->en_tnge_flag = 0;
        g->en_nage_flag = 0;
        return;
    }
    x = g->act_yang;
    y = g2->last_act_yang;
    r = throw_direction(a, 0, x, y, d);
    r = throw_side(a, r, x, y, d);
    z = g->en_dist;
    lim = 1.8f;
    n = 0;
    m = 0;
    if (c & 0x800000) {
        if (r & 0x80000000) {
            if (z <= g->throw_dist_low)
                m = 0x40000000;
            if (z <= lim)
                n = 0x40000000;
        } else if (r & 0x2000000) {
            if (z <= g->throw_dist_back)
                m = 0x1000000;
            if (z <= lim)
                n = 0x1000000;
        } else if (r & 0x8000000) {
            if (z <= g->throw_dist_low)
                m = 0x4000000;
            if (z <= lim)
                n = 0x4000000;
        } else if (r & 0x20000000) {
            if (z <= g->throw_dist_low)
                m = 0x10000000;
            if (z <= lim)
                n = 0x10000000;
        }
    } else if (b & 0x8000) {
        if (r & 0x82000000) {
            if (a & 0x2000000) {
                if (z <= 1.8) {
                    if (a & 0x4000000) {
                        m = 0x40000;
                        n = 0x40000;
                    } else {
                        m = 0x80000;
                        n = 0x80000;
                    }
                }
            } else {
                if (z <= 1.55) {
                    if (a & 0x4000000) {
                        m = 0x100000;
                        n = 0x100000;
                    } else {
                        m = 0x200000;
                        n = 0x200000;
                    }
                }
            }
        }
    } else if ((t = r & 0xA8400000) != 0) {
        ofs = 0;
        if (g2->mot_kind2 & 0x2000)
            ofs += 0.1;
        if (z <= g->throw_dist + ofs)
            m = t;
        if (z <= ofs + 1.5) {
            if (r & 0x80000000)
                m |= 0x800000;
        }
        if (z <= ofs + 1.8)
            n = t;
    } else if (r & 0x2000000) {
        if (z <= g->throw_dist_back)
            m = 0x2000000;
        if (z <= 1.8)
            n = 0x2000000;
    }
    if (g->mot_kind & 0x8000000) {
        n = 0;
        m = 0;
    } else if (!(g2->mot_kind2 & 0x10000)) {
        if (!(b & 0x800000)) {
            if (!(b & 0x20640000) || (b & 0x1000)) {
                m = 0;
                if (!(b & 0x4000))
                    n = 0;
            }
        } else if (!(g2->blow_kind & 0x4000000)) {
            if (g2->mot_coma < g2->motd_main / 2) {
                m = 0;
            } else {
                n = 0;
                m = 0;
            }
        }
    }
    m = wall_throw_flags(r, m, n);
    w = g->mot_kind;
    w2 = g2->mot_kind;
    if (!(w & 0x80BC000) && !(w2 & 0x8090000) && g->throw_chance != 0) {
        if (r & 0xC0000000)
            m |= 0x800;
        else if (r & 0x3000000)
            m |= 0x400;
    }
    if (g->mot_kind2 & 0x80000) {
        if (r & 0x80000000)
            m |= 0x200;
        else if (r & 0x2000000)
            m |= 0x100;
    }
    if (g->nagerenai != 0 || (g2->mot_kind2 & 0x400)) {
        n = 0;
        m = 0;
    }
    g->en_nage_flag = m;
    g->en_tnge_flag = n;
}

/* Which walls are close enough for a throw at the wall. */
int wall_throw_flags(int x, int f, int w)
{
    short d = g->act_yang;
    short e = g->en_dir_yang;
    int r = 0;
    unsigned int a;

    g->wall_right = g->wall_left = g->wall_back = g->wall_front = -1;
    a = d & 0x3FFF;
    if (a > 0xFFF) {
        if (a <= 0x3000)
            return f;
    }
    r = wall_in_direction(g, &g->wall_front, r, 0x80, d, 1.4f);
    r = wall_in_direction(g, &g->wall_back, r, 0x40, d - 0x8000, 1.2f);
    r = wall_in_direction(g, &g->wall_right, r, 0x10, d + 0x4000, 1.4f);
    f |= wall_in_direction(g, &g->wall_left, r, 0x20, d - 0x4000, 1.4f);
    if (f & 0xF0) {
        if ((unsigned short)(d - e + 0xFFF) <= 0x1FFE) {
            if ((f | w) < 0)
                f |= 8;
            else if ((f | w) & 0x40000000)
                f |= 4;
            else if ((f | w) & 0x2000000)
                f |= 2;
        }
    }
    return f;
}

/* Which of the four sides of the ring lies in a direction, by the upper four bits of the angle; -1
   between two sides. */
signed char wall_by_direction[] = {0, -1, -1, 1, 1, -1, -1, 2, 2, -1, -1, 3, 3, -1, -1, 0};

float foe_run_dist = 1.4;

float recalc_dist = 0.01;

float reendir_air = 0.4;

/* Distances for turning to the opponent

   player_set_foe_info turns a fighter only when the two are at least reendir_gnd apart. While
   one of them is in the air, the signs of who faces whom stay as they are nearer than
   facing_dist. mot_test_count is the number of motions. */

float reendir_gnd = 0.6;

float facing_dist = 0.5;

/* Notes which wall lies in direction d, and sets bit c if it is nearer than f. */
int wall_in_direction(int a, signed char *out, int b, int c, unsigned int d, float f)
{
    int v;

    v = (d >> 12) & 0xF;
    v = wall_by_direction[v];
    if (v == -1)
        return b;
    *out = v;
    if (g->remain[v] < f)
        b |= c;
    return b;
}

/* Whether the fighter looks along ang, give or take hi and lo, and the opponent looks the same way
   (0x2000000, from behind) or the other way (0x80000000). */
static inline int facing(short ang, short hi, short lo)
{
    short d = g->act_yang - ang;
    int v = 0;

    if (d < hi) if (d > lo) {
        d = g2->last_act_yang - ang;
        if (d < hi && d > lo)
            v = 0x2000000;
        else {
            d ^= 0x8000;
            if (d < hi && d > lo)
                v = 0x80000000;
        }
    }
    return v;
}

/* Which throws the fighter can make from the air, by angle, distance and height. */
void set_air_throw_flags(int a, int f, int c, short ang)
{
    int mode = 0;
    int v;
    float x, y, y2;

    if (!(g->mot_kind & 0x8000000))
        return;
    if (!((g2->last_act_yang - (short)(ang ^ 0x8000) + 0x4000) & 0x8000) && (f & 0x8020000) == 0x8020000) {
        mode = 1;
    } else {
        v = facing(ang, 0x1554, -0x1554);
        if (v < 0)
            mode = (f & 0x80BB000) ? 1 : 2;
    }
    switch (mode) {
    case 1:
        if (f & 0x1B000)
            return;
        if (!(f & 0x8000000))
            return;
        x = g->en_dist;
        if (x > 1.45)
            return;
        y2 = g2->gpos.y;
        y = g->gpos.y;
        if (y2 < 1.5)
            return;
        if (g->flag & 0x10000000) {
            if (y < 0.4)
                return;
        } else {
            if (y < 0.5)
                return;
        }
        y -= y2;
        y = __builtin_fabs(y);
        if (y > 1.0)
            return;
        g->en_tnge_flag = g->en_nage_flag = 0x8000;
        break;
    case 2:
        x = g->en_dist;
        if (x > 1.3)
            return;
        if (g->flag & 0x10000000)
            return;
        if (g2->flag & 0x800000)
            return;
        y = g->gpos.y;
        if (y > 2.5)
            return;
        if (y < 1.3)
            return;
        g->en_nage_flag |= 0x2000;
        g->en_tnge_flag |= 0x2000;
        break;
    }
}

/* Whether the two face each other, and whether the opponent is turned to or away from the
   fighter. */
int throw_direction(int a, int b, short c, short d, short e)
{
    short v1 = (short)(c - e - 0x8000);
    short v2 = (short)(d - e - 0x8000);
    short w;

    if (v1 <= 0x1553) {
        if (v2 <= 0x1553) {
            if (v1 > -0x1554) {
                if (v2 > -0x1554)
                    return b | 0x400000;
            }
        }
    }
    if (a & 0x800000) {
        w = (short)(d - e);
        if (w <= 0x1ffd) {
            if (w > -0x1ffe)
                return b | 0x2000000;
        }
        w = (short)(w - 0x8000);
        if (w <= 0x1ffe) {
            if (w >= -0x1ffe)
                return b | (int)0x80000000;
        }
    }
    return b;
}

/* Whether the opponent stands sideways to the fighter, for the throws from the side. */
int throw_side(int a, int b, int c, short d, short e)
{
    short v;

    if (b & 0x82400000)
        return b;
    if (!(a & 0x800000))
        return b;
    v = d - e - 0x8000;
    if (v > 0x1554) {
        if (v <= 0x6aa3)
            b |= 0x8000000;
    } else if (v < -0x1554) {
        if (v > -0x6aa4)
            b |= 0x20000000;
    }
    return b;
}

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

    s = c - g2->last_act_yang;
    if (s > 0x1554) return;
    if (s < -0x1554) return;

    v = g2->blow_kind & 0xC0FFFF00;
    if (d > 1.6) {
        v &= 0xFFF7FFFF;
        if (d > 1.8) {
            v &= 0xFFCBF5FF;
            if (d > 2.0)
                v &= 0xFFFCCFFF;
        }
    }
    g->en_blow_kind = v;
}

/* Which move can answer the opponent's throw (command 18 of its move), up to the last frame to ask
   for it. Two bits say that there is still time. While the answer (action 23) waits, nothing
   changes. answer is read at its declaration, before that test: that is why its load sits above the
   beqlr. */
void set_answer_info(void)
{
    int v = g->answer;
    int w;

    if (g->command_later.b[0] == 0x17)
        return;
    if (v >= 0) {
        w = g2->answer_flags;
        g->answer = w;
        if (g2->answer_wait2)
            g->answer |= 0x2000000;
        if (g2->answer_wait)
            g->answer |= 0x4000000;
        if (w == 0)
            return;
    }
    if (g2->answer_until <= g2->mot_coma) {
        g->answer = 0;
        g2->answer_flags = 0;
    }
}

/* Starts the throw that answers the opponent's attack: both get their parts at once. */
void start_answer_throw(void)
{
    unsigned short v;
    ThrowCmd *p;
    signed char s;
    unsigned short h;

    v = g2->action.h[1];
    p = find_move_command(v, 5);
    s = p->damage;
    h = p->foe_move;
    if (v & 0x8000)
        h ^= 0x8000;
    g->command_first.b[0] = 0xd;
    g->command_first.b[1] = 0;
    g->command_first.s[1] = h;
    g2->command_first.b[0] = 0xc;
    g2->command_first.b[1] = 0;
    g2->command_first.s[1] = v;
    g->pos.y = g2->old_pos.y;
    player_touch_down(g->flag, g->mot_kind);
    if (s != 0)
        s = ((signed char)g->motd_damage >> 1) + s;
    g->motd_damage = s;
    g->mot_kind &= ~0x400;
    g2->flag &= ~0x8000000;
    if (g2->flag & 0x200000)
        g->flag |= 0x2000000;
    else
        g->flag &= ~0x2000000;
}
