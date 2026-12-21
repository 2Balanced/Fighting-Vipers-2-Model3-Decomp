/* FUNC 0x47C54 0x3CC */
/* RODATA 0xA1738 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");

extern const Vec3 wall_directions[];
extern int remain_ctr;
extern void player_move_by(Player *, float, float, float);

/* Moves a fighter by the share of the push; what the wall leaves no room for goes to the
   opponent. */
void player_push_body(Player *p)
{
    Player *o = p->enemy;
    float x = p->coli_move.x;
    float y = p->coli_move.y;
    float z = p->coli_move.z;
    float zero = 0;
    float dx, dz, lim, lim2;

    if (z < zero) {
        lim = p->remain[0];
        if (-z > lim) {
            dx = 0;
            dz = -z - lim;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            z = -lim;
        }
    } else {
        lim = p->remain[2];
        if (z > lim) {
            dx = 0;
            dz = -z + lim;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            z = lim;
        }
    }
    if (x < zero) {
        lim2 = p->remain[3];
        if (-x > lim2) {
            dz = zero;
            dx = -x - lim2;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            x = -lim2;
        }
    } else {
        lim2 = p->remain[1];
        if (x > lim2) {
            dz = zero;
            dx = -x + lim2;
            o->coli_move.x += dx;
            o->coli_move.z += dz;
            x = lim2;
        }
    }
    player_move_by(p, x, y, z);
}

/* Turns a push that a wall stops into one along the wall, and cuts it to the room that is left. */
void player_slide_on_wall(Player *p, float *px, float *pz)
{
    float zero = 0;
    float hit = 0;
    float x = *px;
    float z = *pz;
    float dx = cur->dir_gx;
    float dz = cur->dir_gz;
    float v;

    if (p->remain[0] == zero) {
        v = (float)__builtin_fabs(wall_directions[0].x * dx + wall_directions[0].z * dz);
        if (v > 0.5) {
            if (dz > 0.3 || dz < -0.3)
                x += z * dx / dz;
        }
    }
    if (p->remain[2] == zero) {
        v = (float)__builtin_fabs(wall_directions[2].x * dx + wall_directions[2].z * dz);
        if (v > 0.5) {
            if (dz > 0.3 || dz < -0.3)
                x += z * dx / dz;
        }
    }
    if (p->remain[1] == zero) {
        v = (float)__builtin_fabs(wall_directions[1].x * dx + wall_directions[1].z * dz);
        if (v > 0.5) {
            if (dx > 0.3 || dx < -0.3)
                z += x * dz / dx;
        }
    }
    if (p->remain[3] == zero) {
        v = (float)__builtin_fabs(wall_directions[3].x * dx + wall_directions[3].z * dz);
        if (v > 0.5) {
            if (dx > 0.3 || dx < -0.3)
                z += x * dz / dx;
        }
    }
    if (x > zero) {
        if (x > p->remain[1]) {
            x = p->remain[1];
            hit = 1;
        }
    } else {
        if (x < -p->remain[3]) {
            x = -p->remain[3];
            hit = 1;
        }
    }
    if (z > zero) {
        if (z > p->remain[2]) {
            z = p->remain[2];
            hit = 1;
        }
    } else {
        if (z < -p->remain[0]) {
            z = -p->remain[0];
            hit = 1;
        }
    }
    *px = x;
    *pz = z;
    remain_ctr += hit;
}
