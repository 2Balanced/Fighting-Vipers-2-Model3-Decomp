/* FUNC 0x549CC 0xBC */
#include "moves.h"
#include "player.h"

register Player *g asm("r14");

extern void skeleton_set_matrices(void *, int);
extern void make_stance(short, void *);
extern void make_stance_mirrored(short, void *);

/* Works out the poses of the five stances, each also as its mirror image. */
void player_make_stances(void)
{
    MoveList *i = g->moves;

    skeleton_set_matrices(g->nodes, 0);
    make_stance(i->stand, &g->stances[0]);
    make_stance_mirrored(i->stand, &g->stances[5]);
    make_stance(i->crouch, &g->stances[1]);
    make_stance_mirrored(i->crouch, &g->stances[6]);
    make_stance(i->guard, &g->stances[2]);
    make_stance_mirrored(i->guard, &g->stances[7]);
    make_stance(i->guard_crouch, &g->stances[3]);
    make_stance_mirrored(i->guard_crouch, &g->stances[8]);
    make_stance(i->lie, &g->stances[4]);
    make_stance_mirrored(i->lie, &g->stances[9]);
}
