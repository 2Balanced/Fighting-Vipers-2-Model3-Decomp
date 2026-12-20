/* FUNC 0x6B058 0x94 */
#include "camera.h"

extern float sin_angle(unsigned short);
extern float cos_angle(unsigned short);
extern unsigned short D_580B78, D_580B7A;
extern float D_580B74;

extern Camera *D_7515C;

/* Camera mode NAME ENTRY: turns. */
void cam_name(void)
{
    Camera *p;

    p = D_7515C;
    D_580B78 += D_580B7A;
    p->pos.x = D_580B74 * sin_angle(D_580B78);
    p->pos.z = D_580B74 * cos_angle(D_580B78);
    p->yang = D_580B78;
}
