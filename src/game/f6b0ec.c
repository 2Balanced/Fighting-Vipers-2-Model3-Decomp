/* FUNC 0x6B0EC 0x58 */
/* RODATA 0xB2514 */
#include "camera.h"

extern Camera *D_7515C;

/* Camera mode RESULT INIT. */
void cam_result_init(void)
{
    Camera *p = D_7515C;

    p->xang = 0;
    p->yang = 0;
    p->view_ang = 0x2000;
    p->cam_mode = 0x21;
    p->pos.x = 0.0f;
    p->pos.y = 2.0f;
    p->pos.z = 15.0f;
}
