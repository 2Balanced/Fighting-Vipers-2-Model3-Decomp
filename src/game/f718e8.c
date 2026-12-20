/* FUNC 0x718E8 0xAC */
/* RODATA 0xB41AC */
/* DATA 0x2928BC */
#include "camera.h"

extern unsigned short D_5818CA;
extern float D_581800, D_581804;

extern Camera *D_7515C;

extern void light_set_ambient(float, float);
extern void light_set_direct(float);
extern void light_set_angles(unsigned short, int, int);
extern void pmg_new_node(void);

short D_2928BC = 256;

/* The light swings up and down, seen from the camera. Nothing calls it. */
void light_swing(void)
{
    if ((short)D_5818CA > 0x2000)
        D_2928BC = -0x100;
    if ((short)D_5818CA < -0x2000)
        D_2928BC = 0x100;
    D_5818CA += D_2928BC;
    light_set_ambient(D_581800, 1.0f);
    light_set_direct(D_581804);
    light_set_angles(D_5818CA, (unsigned short)D_7515C->yang - 0x8000, 0);
    pmg_new_node();
}
