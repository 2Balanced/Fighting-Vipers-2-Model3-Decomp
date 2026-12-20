/* FUNC 0x71994 0x198 */
/* RODATA 0xB41B0 */
#include "camera.h"

/* light_swing_by_time and light_pulse: one source file in the original, so
   their float constants share one .rodata pool (the double 0.2 of light_pulse
   sits 8-aligned from 0xB41B0, after light_swing_by_time's 1.0f). */
extern unsigned short D_580E2A, D_5818CA;
extern float D_581800, D_581804;
extern unsigned int D_591D14;
extern unsigned short D_5813F4;
extern float D_580D88, D_2928C0;

extern Camera *D_7515C;

extern int abs(int);
extern void light_set_ambient(float, float);
extern void light_set_direct(float);
extern void light_set_angles(unsigned short, int, int);
extern void pmg_new_node(void);

/* The light swings up and down with the frame counter. Nothing calls it. */
void light_swing_by_time(void)
{
    short v;

    v = (D_580E2A & 0x7F) - 0x40;
    v = abs(v);
    D_5818CA = v * 0x100 - 0x2000;
    light_set_ambient(D_581800, 1.0f);
    light_set_direct(D_581804);
    light_set_angles(D_5818CA, (unsigned short)D_7515C->yang - 0x8000, 0);
    pmg_new_node();
}

/* The light gets stronger and weaker. */
void light_pulse(void)
{
    if (D_591D14 & 0x4000000)
        return;
    D_580D88 += D_2928C0;
    if (D_580D88 > 0.5) {
        D_2928C0 = -0.01f;
        D_580D88 = 0.5f;
    }
    if (D_580D88 < 0.2) {
        D_2928C0 = 0.01f;
        D_580D88 = 0.2f;
    }
    light_set_ambient(D_580D88, 1.0f);
    light_set_direct(D_580D88);
    light_set_angles(D_5813F4, (unsigned short)D_7515C->yang - 0x8000, 0);
    pmg_new_node();
}
