/* FUNC 0x74358 0x58 */
#include "skeleton.h"

typedef struct {
    float m[4][3];              /* rotation rows, then the translation row (0x24) */
} Mtx;

extern Object *moving_objects;
extern Object *heli_info_object;
extern short light_yang, light_xang;
extern int atan2_angle(float, float);

/* The light comes from the helicopter: light_yang is the direction from it to the middle,
   light_xang is fixed at 0x2000. The matrix is reached through a struct pointer: as a bare
   float[4][3] the offsets fold differently. */
void light_from_heli(void)
{
    Object *v = moving_objects;
    Mtx *m = &v->mtx[0];

    heli_info_object = v;
    light_yang = atan2_angle(-m->m[3][2], -m->m[3][0]);
    light_xang = 0x2000;
}
