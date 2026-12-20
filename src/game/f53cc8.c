/* FUNC 0x53CC8 0x90 */
/* RODATA 0xA2560 */
#include "skeleton.h"

extern void mtx_push(Object *);
extern void object_set_matrices(Object *);
extern void object_animate(int, int, float);
extern void mtx_pop(void);

/* Works out the pose of a moving object. */
void object_make_pose(Object *p)
{
    float f;

    mtx_push(p);
    object_set_matrices(p);
    f = p->frame;
    object_animate((int)p->nodes, (int)p->joints, f * 0.03333333333333333);
    mtx_pop();
}
