/* FUNC 0x5805C 0x680 */
/* RODATA 0xB0EC0 */
/* DATA 0x276B00 */
#include "cloth.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int debug_switches;
extern float stage_gravity;
extern Wind *osage_ptr;
extern float cloth_speeds[2][0x1000], cloth_forces[2][0x1000];
extern void ramobj_add();
extern void cloth_reset(Player *, RamObject *, Swing *);
extern float ground_height(float, float);
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_point_to(float *, float, float, float);
extern void mtx_vec_to(Vec3 *, float, float, float);
extern float rsqrt_fast(float);
extern float keep_within(Vec3 *, float, float, float, float, float, float, float);
extern int cloth_out_of_body(Player *, float, float, float, Solid *, Vec3 *);

float cloth_more_stiffness = 0;
float cloth_more_damping = 0;
float cloth_more_weight = 0;
float cloth_more_reach = 0;

/* Moves one piece: the top row hangs on a bone, the other points fall, pull at each other and stay
   out of the body. */
void cloth_step(Player *p, RamObject *s, Swing *c)
{
    Vec3 v;
    int i, j, n, m;
    float rest, damp, stiff, grav, lim, ground;
    float x, y, z, wx, wy, wz, t;
    float *len, *nrm, *force, *next;
    float *src, *d, *vel, *prev, *row;
    signed char no;
    float (*mt)[12];
    int hit;

    if (cur->flag < 0 && (debug_switches & 0x4000000)) {
        ramobj_add(s);
        return;
    }
    if (s->size == 0)
        return;
    if ((p->flag & ~p->old_flag & 0x1000000) || (cur->flag & 4))
        cloth_reset(p, s, c);
    no = p->no;
    len = s->neighbours->lengths;
    nrm = s->neighbours->normals;
    ground = ground_height(p->pos.x, p->pos.z);
    stiff = c->stiffness;
    damp = c->damping;
    grav = c->weight;
    lim = c->reach;
    stiff += cloth_more_stiffness;
    damp += cloth_more_damping;
    grav += cloth_more_weight;
    lim += cloth_more_reach;
    mtx_push();
    mt = p->mtx[0];
    mtx_load(mt[c->bone]);
    vel = cloth_speeds[no];
    force = cloth_forces[no];
    n = s->columns;
    m = s->rows;
    src = s->source;
    d = s->points;
    prev = d;
    for (i = 0; i < n; i++) {
        mtx_point_to(d, src[0], src[1], src[2]);
        src += 3;
        d += 3;
        vel += 3;
        force += 3;
    }
    next = force + n * 3;
    for (i = 1; i < m; i++) {
        row = d;
        for (j = 0; j < n; j++) {
            x = d[0] - prev[0];
            y = d[1] - prev[1];
            z = d[2] - prev[2];
            t = (float)__builtin_fabs(y) * rsqrt_fast(x * x + y * y + z * z);
            rest = *len++;
            wx = osage_ptr->wind.x * t;
            wy = osage_ptr->wind.y * t;
            wz = osage_ptr->wind.z * t;
            *force++ = stage_gravity * x * t / rest;
            *force++ = stage_gravity * y * t / rest;
            *force++ = stage_gravity * z * t / rest;
            x = d[0] + vel[0];
            y = d[1] + vel[1] - stage_gravity;
            z = d[2] + vel[2];
            mtx_vec_to(&v, *nrm++ * stiff, *nrm++ * stiff, *nrm++ * stiff);
            x += v.x;
            y += v.y;
            z += v.z;
            y -= grav;
            if (i != m - 1) {
                x += *next++;
                y += *next++;
                z += *next++;
            }
            x += wx;
            y += wy;
            z += wz;
            if (j != n - 1) {
                keep_within(&v, x, y, z, d[3], d[4], d[5], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            } else if (c->ring != 0) {
                keep_within(&v, x, y, z, row[0], row[1], row[2], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            }
            if (j != 0) {
                keep_within(&v, x, y, z, d[-3], d[-2], d[-1], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            } else if (c->ring != 0) {
                keep_within(&v, x, y, z, d[(n - 1) * 3], d[(n - 1) * 3 + 1], d[(n - 1) * 3 + 2], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            }
            keep_within(&v, x, y, z, prev[0], prev[1], prev[2], rest);
            x = v.x;
            y = v.y;
            z = v.z;
            cloth_out_of_body(p, x, y, z, c->solids, &v);
            x = v.x;
            y = v.y;
            z = v.z;
            hit = 0;
            if (y < ground) {
                y = ground;
                hit = 1;
            }
            if (hit == 0) {
                vel[0] = (x - d[0]) * damp;
                vel[1] = (y - d[1]) * damp;
                vel[2] = (z - d[2]) * damp;
            } else {
                vel[0] = 0;
                vel[1] = (y - d[1]) * damp;
                vel[2] = 0;
            }
            d[0] = x;
            d[1] = y;
            d[2] = z;
            prev += 3;
            d += 3;
            vel += 3;
        }
    }
    ramobj_add(s);
    mtx_pop();
}
