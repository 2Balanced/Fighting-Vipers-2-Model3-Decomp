/* FUNC 0x73B38 0x148 */
#include "scene.h"

extern Object *D_274DB4[];
extern Node *D_274DD4[];
extern void skeleton_build(int, int, Node *, int);
extern void skeleton_set_parents(Node *, Node *);
extern void object_unpack_motion(Object *, unsigned short);

/* Film: the moving objects of a scene. */
void demo_start_objects(Scene *p)
{
    Group *q = p->group;
    int flags = q->which;
    int *a = q->joints;
    int *b = q->models;
    float *f = q->scale;
    unsigned short *c = q->motion;
    int mask = q != 0;
    int i;

    for (i = 0; i < 8; i++, c++, b++, a++, mask <<= 1) {
        Object *o = D_274DB4[i];

        if (flags & mask) {
            o->on = 1;
            o->frame = 1;
            o->joints = *a;
            o->models = *b;
            o->scale = *f;
            o->motion = *c;
            o->length = p->frames;
            skeleton_build(0, 4, D_274DD4[i], (int)o->joints);
            skeleton_set_parents(D_274DD4[i], 0);
            object_unpack_motion(o, *c);
        } else
            o->on = 0;
    }
}
