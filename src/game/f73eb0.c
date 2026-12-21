/* FUNC 0x73EB0 0x140 */
#include "scene.h"

extern Object *moving_objects[];
extern Node *moving_object_nodes[];
extern MotionData CROM_MOTIONS[];
extern void skeleton_build(int, int, Node *, int);
extern void skeleton_set_parents(Node *, Node *);
extern void object_unpack_motion(Object *, unsigned short);

/* Sets up the moving objects of a stage, up to eight: joints, models and motion of each. */
void stage_start_objects(Group *a)
{
    int f = a->which;
    int *p = a->joints;
    int *q = a->models;
    unsigned short *h = a->motion;
    int mask = 1;
    int i;

    for (i = 0; i < 8; i++, h++, q++, p++, mask <<= 1) {
        Object *o = moving_objects[i];

        if (f & mask) {
            unsigned short n;
            MotionData *m = &CROM_MOTIONS[*h];

            n = *m[-1].length;
            o->on = 1;
            o->frame = 1;
            o->joints = *p;
            o->models = *q;
            o->motion = *h;
            o->length = n;
            skeleton_build(0, 4, moving_object_nodes[i], (int)o->joints);
            skeleton_set_parents(moving_object_nodes[i], 0);
            object_unpack_motion(o, *h);
        } else
            o->on = 0;
    }
}
