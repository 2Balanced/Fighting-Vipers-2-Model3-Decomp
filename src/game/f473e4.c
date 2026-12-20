/* FUNC 0x473E4 0x18C */
/* RODATA 0xA1700 */
#include "coli.h"
#include "player.h"

register Coli *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern void player_push_body(Player *);
extern void player_move_by(Player *, float, float, float);

/* Pushes both bodies by their shares. One that has a wall close behind it stays, and the other gets
   the whole way. */
void coli_push_bodies(Vec3 *a, Vec3 *b)
{
    int p = g->near;
    int q = g2->near;
    float zero = 0;

    if ((p != 0 && q != 0) || (p == 0 && q == 0)) {
        a->x = g->coli_move.x;
        a->z = g->coli_move.z;
        b->x = g2->coli_move.x;
        b->z = g2->coli_move.z;
        player_push_body(g);
        player_push_body(g2);
    } else if (p != 0) {
        g2->coli_move.x -= g->coli_move.x;
        g2->coli_move.z -= g->coli_move.z;
        b->x = g2->coli_move.x;
        b->z = g2->coli_move.z;
        g->coli_move.x = zero;
        g->coli_move.z = zero;
        a->x = zero;
        a->z = zero;
        player_move_by(g, g->coli_move.x, g->coli_move.y, g->coli_move.z);
        player_move_by(g2, g2->coli_move.x, g2->coli_move.y, g2->coli_move.z);
    } else if (q != 0) {
        g->coli_move.x -= g2->coli_move.x;
        g->coli_move.z -= g2->coli_move.z;
        a->x = g->coli_move.x;
        a->z = g->coli_move.z;
        g2->coli_move.x = zero;
        g2->coli_move.z = zero;
        b->x = zero;
        b->z = zero;
        player_move_by(g, g->coli_move.x, g->coli_move.y, g->coli_move.z);
        player_move_by(g2, g2->coli_move.x, g2->coli_move.y, g2->coli_move.z);
    }
    cur->rob0_x += g->coli_move.x;
    cur->rob0_z += g->coli_move.z;
    cur->rob1_x += g2->coli_move.x;
    cur->rob1_z += g2->coli_move.z;
}
