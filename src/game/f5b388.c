/* FUNC 0x5B388 0xD0 */
/* RODATA 0xB1078 */
/* DATA 0x279632 */
#include "camera.h"

extern Camera *camera_ptr;
extern short light_yang, light_xang;
extern float light_ambient, light_direct, fog_ambient;
extern int pmg_flags;
extern void set_light_angles(int, int, int);

unsigned char D_279632 = 0;
/* fight_status_reset clears these, nothing reads them. */
unsigned char D_279633 = 0, D_279634 = 0, D_279635 = 0, D_279636 = 0;

/* Camera and light for looking at a model at the origin. Nothing calls it. */
void set_view_for_model(void)
{
    Camera *o = camera_ptr;
    float c, d, e, f1, f2, f3;

    c = 0.0f;
    d = 0.1f;
    e = 3.1f;
    f1 = 1.0f;
    f2 = 1.0f;
    f3 = 0.8f;
    D_279632 = 0;
    o->pos.y = d;
    o->pos.z = e;
    o->xang = 0;
    o->yang = 0;
    o->view_ang = 0x2000;
    o->cam_mode = 0;
    light_yang = 0x4000;
    light_xang = 0x4000;
    light_ambient = f3;
    o->pos.x = c;
    light_direct = f1;
    fog_ambient = f2;
    set_light_angles(-0x4000, -0x4000, 0);
    pmg_flags |= 0x7000000;
}
