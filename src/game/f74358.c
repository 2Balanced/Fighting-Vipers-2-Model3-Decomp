/* FUNC 0x74358 0x58 */
#include "skeleton.h"

typedef struct {
    float m[4][3];              /* rotation rows, then the translation row (0x24) */
} Mtx;

extern Object *D_274DB4;
extern Object *D_580E20;
extern short D_5813F6, D_5813F4;
extern int atan2_angle(float, float);

/* The light comes from the helicopter: D_5813F6 is the angle of its place, D_5813F4 is fixed at
   0x2000. The matrix is reached through a struct pointer: as a bare float[4][3] the offsets fold
   differently. */
void light_from_heli(void)
{
    Object *v = D_274DB4;
    Mtx *m = &v->mtx[0];

    D_580E20 = v;
    D_5813F6 = atan2_angle(-m->m[3][2], -m->m[3][0]);
    D_5813F4 = 0x2000;
}
