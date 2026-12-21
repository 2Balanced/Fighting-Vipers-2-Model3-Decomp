/* FUNC 0x718E8 0xAC */
/* RODATA 0xB41AC */
/* DATA 0x2928BC */
#include "camera.h"

extern unsigned short light_swing_xang;
extern float swing_light_ambi, swing_light_intensity;

extern Camera *D_7515C;

extern void light_set_ambient(float, float);
extern void light_set_direct(float);
extern void light_set_angles(unsigned short, int, int);
extern void pmg_new_node(void);

short D_2928BC = 256;

/* The light swings up and down, seen from the camera. Nothing calls it. */
void light_swing(void)
{
    if ((short)light_swing_xang > 0x2000)
        D_2928BC = -0x100;
    if ((short)light_swing_xang < -0x2000)
        D_2928BC = 0x100;
    light_swing_xang += D_2928BC;
    light_set_ambient(swing_light_ambi, 1.0f);
    light_set_direct(swing_light_intensity);
    light_set_angles(light_swing_xang, (unsigned short)D_7515C->yang - 0x8000, 0);
    pmg_new_node();
}
