/* FUNC 0x71994 0x198 */
/* RODATA 0xB41B0 */
#include "camera.h"

/* light_swing_by_time and light_pulse: one source file in the original, so
   their float constants share one .rodata pool (the double 0.2 of light_pulse
   sits 8-aligned from 0xB41B0, after light_swing_by_time's 1.0f). */
extern int frame_count;
extern unsigned short light_swing_xang;
extern float swing_light_ambi, swing_light_intensity;
extern unsigned int debug_switches;
extern unsigned short light_xang;
extern float light_pulse_level, light_pulse_step;

extern Camera *camera_ptr;

extern int abs(int);
extern void light_set_ambient(float, float);
extern void light_set_direct(float);
extern void light_set_angles(unsigned short, int, int);
extern void pmg_new_node(void);

/* The light swings up and down with the frame counter. Nothing calls it. */
void light_swing_by_time(void)
{
    short v;

    v = (frame_count & 0x7F) - 0x40;
    v = abs(v);
    light_swing_xang = v * 0x100 - 0x2000;
    light_set_ambient(swing_light_ambi, 1.0f);
    light_set_direct(swing_light_intensity);
    light_set_angles(light_swing_xang, (unsigned short)camera_ptr->yang - 0x8000, 0);
    pmg_new_node();
}

/* The light gets stronger and weaker. */
void light_pulse(void)
{
    if (debug_switches & 0x4000000)
        return;
    light_pulse_level += light_pulse_step;
    if (light_pulse_level > 0.5) {
        light_pulse_step = -0.01f;
        light_pulse_level = 0.5f;
    }
    if (light_pulse_level < 0.2) {
        light_pulse_step = 0.01f;
        light_pulse_level = 0.2f;
    }
    light_set_ambient(light_pulse_level, 1.0f);
    light_set_direct(light_pulse_level);
    light_set_angles(light_xang, (unsigned short)camera_ptr->yang - 0x8000, 0);
    pmg_new_node();
}
