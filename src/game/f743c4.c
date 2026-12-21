/* FUNC 0x743C4 0x4C */
#include "skeleton.h"

extern int heli_info_no;
extern Object *moving_objects[];
extern int heli_info_object;
extern float heli_info_x, heli_info_y, heli_info_z;

/* One frame of the window HELI_INFO: where the object is. */
void heli_info_step(void)
{
    Object *p;
    float *m;

    p = moving_objects[heli_info_no];
    heli_info_object = (int)p;
    m = p->mtx[0];
    heli_info_x = m[9];
    heli_info_y = m[10];
    heli_info_z = m[11];
}
