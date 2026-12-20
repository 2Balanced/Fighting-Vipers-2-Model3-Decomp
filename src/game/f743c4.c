/* FUNC 0x743C4 0x4C */
#include "skeleton.h"

extern int D_580E00;
extern Object *D_274DB4[];
extern int D_580E20;
extern float D_580DB8, D_580DBC, D_580E24;

/* One frame of the window HELI_INFO: where the object is. */
void heli_info_step(void)
{
    Object *p;
    float *m;

    p = D_274DB4[D_580E00];
    D_580E20 = (int)p;
    m = p->mtx[0];
    D_580DB8 = m[9];
    D_580DBC = m[10];
    D_580E24 = m[11];
}
