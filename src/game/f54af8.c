/* FUNC 0x54AF8 0x78 */
/* RODATA 0xA25B4 */
#include "player.h"

register Player *g asm("r14");

extern char tokio_joints[];
extern void motion_unpack(int);
extern void skeleton_animate(int, char *, float);
extern void skeleton_mirror(int);
extern void skeleton_matrices(int, int);
extern void copy_pose(float (*)[12], int);

/* The pose of motion a at its beginning, as its mirror image. */
void make_stance_mirrored(int a, int b)
{
    motion_unpack((short)a);
    skeleton_animate((int)g->nodes, tokio_joints, 0.033333335f);
    skeleton_mirror((int)g->nodes);
    skeleton_matrices((int)g->nodes, (int)g->joints);
    copy_pose(g->mtx[0], b);
}
