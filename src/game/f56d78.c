/* FUNC 0x56D78 0x1A4 */
/* DATA 0x2750E8 */
#include "cloth.h"
#include "player.h"
#include "trail.h"

register Player *g asm("r14");

extern Trail trail_records[][11];
extern RamObject trail_objects[][11];
extern char trail_memory[][11][0x1000];
extern void ramobj_load();
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void transform_point_store(float *, float, float, float);

/* The two parts of the body each weapon trail hangs between: twelve pairs. */
unsigned char trail_parts[] = {10, 11, 6, 7, 9, 10, 5, 6, 21, 23, 16, 18, 20, 21, 15, 16, 13, 3, 11, 26, 7,
    24, 0, 0};
/* The same for a fighter who is mirrored. */
unsigned char trail_parts_mirrored[] = {6, 7, 10, 11, 5, 6, 9, 10, 16, 18, 21, 23, 15, 16, 20, 21, 13, 3, 7,
    24, 11, 26, 0, 0};

/* Starts trail n of a fighter for a frames; p and q are the places of its two edges on their
   bones. */
void trail_start(int n, unsigned char a, float *p, float *q)
{
    float v[3];
    int k = g->no;
    Trail *r = &trail_records[k][n];
    unsigned char *t;
    float *s;
    float (*m)[12];
    int i, j;

    r->on = 1;
    r->frames = 0;
    r->length = a;
    for (i = 0; i < 3; i++) {
        r->edge1[i] = p[i];
        r->edge2[i] = q[i];
    }
    if (!(g->flag & 0x2000000))
        t = trail_parts;
    else
        t = trail_parts_mirrored;
    ramobj_load(&trail_objects[k][n], 0xD6F, trail_memory[k][n]);
    mtx_push();
    m = g->mtx[0];
    for (i = 0; i < 2; i++) {
        mtx_load(m[t[n * 2 + i]]);
        transform_point_store(v, r->edge1[0], r->edge1[1], r->edge1[2]);
        r->bones[i] = t[n * 2 + i];
        s = r->points[i][0];
        s--;
        for (j = 0; j < 34; j++) {
            *++s = v[0];
            *++s = v[1];
            *++s = v[2];
        }
    }
    mtx_pop();
}
