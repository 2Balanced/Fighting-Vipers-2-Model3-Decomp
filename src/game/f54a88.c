/* FUNC 0x54A88 0x70 */
/* RODATA 0xA25B0 */
#include "player.h"

register Player *g asm("r14");

extern void motion_unpack(int);
extern void skeleton_animate(int, float, char *);
extern void skeleton_matrices(int, int);
extern void copy_pose(float (*)[12], char *);
extern char D_AB414[];

/* The pose of motion a at its beginning. */
void make_stance(short a, char *b)
{
    motion_unpack(a);
    skeleton_animate((int)g->nodes, 0.033333335f, D_AB414);
    skeleton_matrices((int)g->nodes, (int)g->joints);
    copy_pose(g->mtx[0], b);
}
