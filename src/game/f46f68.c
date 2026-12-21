/* FUNC 0x46F68 0x3E8 */
/* RODATA 0xA16C8 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");

extern float cage_height;
extern const Vec3 wall_directions[4];
extern float rsqrt_step2(float, float, float);
extern float cos_angle(int), sin_angle(int);

/* Sets a vector to 0. */
void vec_clear(float *v)
{
    v[0] = 0.0f;
    v[1] = 0.0f;
    v[2] = 0.0f;
}

/* What touching a wall does: the fighter stops, slides along it, bounces off or hits it, and a last
   blow breaks it. */
void player_touch_wall(Player *p, Player *q)
{
    float zero = 0;
    float x, z, d, t, u;
    float *out;
    const Vec3 *n;
    int mask, done, bit;
    int i, k, a;

    mask = p->touch;
    done = 0;
    p->slip = 0;
    if (mask == 0)
        return;
    if (!(p->mot_kind & 0x8000000)) {
        p->spd.x = zero;
        p->spd.z = zero;
        p->acc.x = zero;
        p->acc.z = zero;
    }
    if (p->energy > 0) {
        x = p->spd.x;
        z = p->spd.z;
        d = x * x + z * z;
        out = cur->naiseki_wall;
        n = wall_directions;
        if (d > 0.0) {
            t = rsqrt_step2(d, 0.5f, 1.5f);
            x = x * t;
            z = z * t;
        } else {
            x = sin_angle((unsigned short)p->act_yang);
            z = -cos_angle((unsigned short)p->act_yang);
        }
        for (i = 0, bit = 1; i < 4; i++, n++, out++, bit <<= 1) {
            if (mask & bit) {
                u = __builtin_fabs(n->x * x + n->z * z);
                if (u != 0.0)
                    *out = u;
                if (u < 0.5) {
                    mask &= ~bit;
                    done |= bit;
                    k = p->taken_strength;
                    if (p->energy > 0 && (k == 5 || k == 0xB)) {
                        if (done & 5)
                            p->spd.z = -p->spd.z;
                        else
                            p->spd.x = -p->spd.x;
                    }
                }
            }
        }
        p->touch = mask;
        p->slip = done;
        if (mask == 0)
            return;
    } else if (p->y_min > cage_height + 0.2 && p->energy <= 0 && mask != 0 && !(p->mot_kind & 0x1000) &&
    p->spd.x != zero) {
        p->wall_stop |= 1;
    }
    if (p->wall_stop != 0)
        return;
    if (!(p->mot_kind & 0x88000000) && p->en_flag >= 0)
        return;
    if (!(p->mot_kind2 & 4))
        return;
    k = p->taken_strength;
    if (p->energy <= 0 && q->energy > 0 && (k == 5 || k == 0xB)) {
        cur->wall_break |= p->near;
        return;
    }
    p->spd.x = zero;
    p->spd.z = zero;
    p->acc.x = zero;
    p->acc.z = zero;
    p->walls_hit = p->touch_org;
    if (p->mot_kind & 0x100) {
        if (p->gpos.y > 0.95) {
            a = 0x9E;
        } else {
            a = 0x370;
            if (!(p->motd_kind & 0x100))
                p->yang -= 0x8000;
        }
    } else {
        if (p->gpos.y > 0.95)
            a = 0x9E;
        else
            a = p->wall_move;
    }
    a += 0x2C000000;
    p->command_first.w = a;
}
