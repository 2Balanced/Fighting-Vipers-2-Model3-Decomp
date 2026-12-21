/* FUNC 0x56FA8 0x280 */
#include "cloth.h"
#include "player.h"
#include "trail.h"

register TrailTask *cur asm("r12");

extern Trail trail_records[][11];
extern RamObject trail_objects[][11];
extern int debug_switches;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void transform_point_store(float *, float, float, float);
extern void ramobj_add();

/* Moves the trails of a fighter on and works out their shape: the two rows of points that
   trail_start set up move along with their bones, and the last 17 steps go into the strip's vertex
   buffer. `out` is used for the call arguments too: that is what puts it first in register
   allocation (r8). */
void player_trails(Player *p)
{
    int id, i, j, k, n;
    Trail *r;
    float *out;
    float (*m1)[12], (*m2)[12];
    float v[3];

    mtx_push();
    id = p->no;
    m1 = p->mtx[0];
    m2 = p->mtx[1];
    for (i = 0; i < 11; i++) {
        r = &trail_records[id][i];
        if (r->on == 0)
            continue;
        if (!(debug_switches & 0x4000000)) {
            if (++r->frames >= r->length) {
                r->on = 0;
                continue;
            }
        }
        mtx_load(m2[r->bones[0]]);
        out = r->points[0][cur->place * 2];
        transform_point_store(out, r->edge1[0], r->edge1[1], r->edge1[2]);
        mtx_load(m1[r->bones[0]]);
        out = r->points[0][cur->place * 2 + 1];
        transform_point_store(out, r->edge1[0], r->edge1[1], r->edge1[2]);
        mtx_load(m2[r->bones[1]]);
        out = r->points[1][cur->place * 2];
        transform_point_store(out, r->edge2[0], r->edge2[1], r->edge2[2]);
        mtx_load(m1[r->bones[1]]);
        out = r->points[1][cur->place * 2 + 1];
        transform_point_store(out, r->edge2[0], r->edge2[1], r->edge2[2]);
        out = (float *)trail_objects[id][i].points;
        n = cur->place * 2 + 1;
        for (j = 0; j < 17; j++) {
            for (k = 0; k < 3; k++) {
                out[(j * 2) * 3 + k] = r->points[0][n][k];
                out[(j * 2 + 1) * 3 + k] = r->points[1][n][k];
            }
            n--;
            n = n >= 0 ? n : 33;
        }
        ramobj_add(&trail_objects[id][i]);
    }
    mtx_pop();
}
