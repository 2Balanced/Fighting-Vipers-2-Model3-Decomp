/* FUNC 0x424E0 0xD8 */
#include "camera.h"
#include "move.h"
#include "player.h"

register Player *g asm("r14");
extern Camera *camera_ptr;
extern unsigned int main_mode_mask, sub_mode_mask;

/* Event 46: starts the camera of a throw. */
void event_throw_camera(short v, int unused, ShortEvent **pp)
{
    ShortEvent *r = *pp;
    int flag;

    camera_ptr->nage_no = r->head.n;
    if (r->a == 0) {
        int t = (unsigned short)g->motd_follow2 - 15;
        t -= v;
        camera_ptr->nage_last = t;
        if (t & 0x8000)
            camera_ptr->nage_last = 0;
    } else {
        camera_ptr->nage_last = r->a;
    }
    camera_ptr->nage_flag = r->b;
    flag = 0;
    if (!(main_mode_mask & 0x3000000))
        flag = 1;
    else if (!(sub_mode_mask & 0x18000))
        flag = 1;
    if ((r->b & 1) && flag == 1) {
        camera_ptr->nage_back = camera_ptr->cam_mode;
        camera_ptr->cam_mode = 0x1e;
        camera_ptr->nage_rob = g;
        camera_ptr->nage_frame = v;
    }
    r++;
    *pp = r;
}
