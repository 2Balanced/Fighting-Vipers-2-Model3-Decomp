/* FUNC 0x41DB0 0x30 */
#include "camera.h"
#include "move.h"

extern Camera *camera_ptr;

/* Event 15: shakes the camera up and down. */
void event_shake(short a, short b, ShakeEvent **pp)
{
    ShakeEvent *p = *pp;

    if (a == b) {
        float v = p->value;
        camera_ptr->shake_y = v;
    }
    p++;
    *pp = p;
}
