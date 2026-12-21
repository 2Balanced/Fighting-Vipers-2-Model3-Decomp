/* FUNC 0x71B2C 0x210 */
/* RODATA 0xB41E0 */
extern unsigned char light_flash_asked;
extern unsigned int light_flash_timer;
extern float light_direct, light_ambient, fog_ambient;
extern float light_flash_direct, light_flash_ambient, light_flash_fog;
extern float light_out_direct_step, light_out_ambient_step, light_out_fog_step;
extern float light_flash_direct0, light_flash_ambient0, light_flash_fog0;
extern float light_in_direct_step, light_in_ambient_step, light_in_fog_step;
extern void light_set_direct(float x);
extern void light_set_ambient(float a, float b);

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
