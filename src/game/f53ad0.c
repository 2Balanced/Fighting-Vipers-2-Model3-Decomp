/* FUNC 0x53AD0 0x194 */
/* RODATA 0xA2550 */
#include "player.h"

register Player *g asm("r14");

extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void weapon_set_matrices(void *, int);
extern void weapon_animate(void *, void *, float);
extern void weapon_mirror(void *);
extern void weapon_matrices(void *, void *);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(int);
extern void mtx_mul(float *), mtx_store(float *);

/* Works out the pose of the weapon. */
void weapon_make_pose(void)
{
    float t, d;
    int f;
    int i;
    float (*a)[12];
    float (*b)[12];

    mtx_push();
    d = 0;
    f = g->flag;
    t = g->mot_comaf;
    if (g->mot_coma != 1)
        d = -0.5f;
    weapon_set_matrices(g->weapon_nodes, 1);
    weapon_animate(g->weapon_nodes, g->joints, (t + d) * (1.0 / 30.0));
    if (f & 0x2000000)
        weapon_mirror(g->weapon_nodes);
    weapon_matrices(g->weapon_nodes, g->joints);
    weapon_set_matrices(g->weapon_nodes, 0);
    weapon_animate(g->weapon_nodes, g->joints, t * (1.0 / 30.0));
    if (f & 0x2000000)
        weapon_mirror(g->weapon_nodes);
    weapon_matrices(g->weapon_nodes, g->joints);
    mtx_identity();
    mtx_translate(g->pos.x, g->pos.y, g->pos.z);
    mtx_turn_y(-(unsigned short)g->yang);
    a = &g->mtx[0][24];
    b = &g->mtx[1][24];
    for (i = 0; i < 2; i++, a++, b++) {
        mtx_push();
        mtx_mul(*a);
        mtx_store(*a);
        mtx_pop();
        mtx_push();
        mtx_mul(*b);
        mtx_store(*b);
        mtx_pop();
    }
    mtx_pop();
}
