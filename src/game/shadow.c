/* FUNC 0x717FC 0x540 */
/* RODATA 0xB41A0 */
/* DATA 0x2928BC */

/* The light: the shadows' angles, swinging and pulsing */

#include "player.h"
#include "camera.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char stage_no, light_flash_asked;
extern unsigned short light_xang, light_yang, light_swing_xang;
extern float swing_light_ambi, swing_light_intensity, light_pulse_level, light_direct, light_ambient;
extern float fog_ambient, light_flash_direct, light_flash_ambient, light_flash_fog, light_out_direct_step;
extern float light_out_ambient_step, light_out_fog_step, light_flash_direct0, light_flash_ambient0;
extern float light_flash_fog0, light_in_direct_step, light_in_ambient_step, light_in_fog_step;
extern Camera *camera_ptr;
extern char light_cursor_text[];
extern int frame_count;
extern unsigned int debug_switches, light_flash_timer;

extern float fabsf(float);
extern float length2(float, float);
extern short atan2_angle(float, float);
extern short angle_between(float, float, float, float);
extern void light_set_angles(unsigned short, int, int);
extern void pmg_new_node(void);
extern int abs(int);
extern void light_set_ambient(float a, float b);
extern void light_set_direct(float x);

/* The direction of a fighter's shadow. In the stage ROOM_00 it points away from the middle of the
   ring, in TOWER and BUILDING towards it. */
void player_shadow_angles(void)
{
    switch (stage_no) {
    case 3:
        g->shadow_xang = atan2_angle(length2(g->gpos.x, g->gpos.z), 3.0f);
        g->shadow_yang = angle_between(g->gpos.x, g->gpos.z, 0.0f, 0.0f);
        break;
    case 10:
    case 11:
        g->shadow_xang = atan2_angle(length2(fabsf(g->gpos.x), fabsf(g->gpos.z)), 5.0f);
        g->shadow_yang = angle_between(0.0f, 0.0f, g->gpos.x, g->gpos.z);
        break;
    default:
        g->shadow_xang = light_xang;
        g->shadow_yang = light_yang;
        break;
    }
}

short light_swing_step = 256;

/* The light of the stage WESTERN goes up and down

   What light_pulse adds to its strength each frame, between 0.2 and 0.5. */

float light_pulse_step = 0.01;

/* The light swings up and down, seen from the camera. Nothing calls it. */
void light_swing(void)
{
    if ((short)light_swing_xang > 0x2000)
        light_swing_step = -0x100;
    if ((short)light_swing_xang < -0x2000)
        light_swing_step = 0x100;
    light_swing_xang += light_swing_step;
    light_set_ambient(swing_light_ambi, 1.0f);
    light_set_direct(swing_light_intensity);
    light_set_angles(light_swing_xang, (unsigned short)camera_ptr->yang - 0x8000, 0);
    pmg_new_node();
}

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

/* The light goes out and comes back within eleven frames. */
void light_flash_step(void)
{
    if (light_flash_asked != 0) {
        light_flash_timer = 11;
        light_flash_asked = 0;
        light_flash_direct0 = light_flash_direct = light_direct;
        light_flash_ambient0 = light_flash_ambient = light_ambient;
        light_flash_fog0 = light_flash_fog = fog_ambient;
        light_out_direct_step = 0.0 - light_flash_direct0;
        light_out_ambient_step = 0.0 - light_flash_ambient0;
        light_out_fog_step = 0.0 - light_flash_fog0;
        light_in_direct_step = (light_flash_direct0 - 0.0) / 10.0;
        light_in_ambient_step = (light_flash_ambient0 - 0.0) / 10.0;
        light_in_fog_step = (light_flash_fog0 - 0.0) / 10.0;
    }
    if (light_flash_timer != 0) {
        if (light_flash_timer > 10) {
            light_flash_direct += light_out_direct_step;
            light_flash_ambient += light_out_ambient_step;
            light_flash_fog += light_out_fog_step;
        } else {
            light_flash_direct += light_in_direct_step;
            light_flash_ambient += light_in_ambient_step;
            light_flash_fog += light_in_fog_step;
        }
        if (--light_flash_timer == 0) {
            light_flash_direct = light_flash_direct0;
            light_flash_ambient = light_flash_ambient0;
            light_flash_fog = light_flash_fog0;
        }
        light_set_direct(light_flash_direct);
        light_set_ambient(light_flash_ambient, light_flash_fog);
    }
}
