/* FUNC 0x6B058 0x94 */
#include "camera.h"

extern float sin_angle(unsigned short);
extern float cos_angle(unsigned short);
extern unsigned short name_cam_angle, name_cam_step;
extern float name_cam_distance;

extern Camera *camera_ptr;

/* Camera mode NAME ENTRY: turns. */
void cam_name(void)
{
    Camera *p;

    p = camera_ptr;
    name_cam_angle += name_cam_step;
    p->pos.x = name_cam_distance * sin_angle(name_cam_angle);
    p->pos.z = name_cam_distance * cos_angle(name_cam_angle);
    p->yang = name_cam_angle;
}
