/* FUNC 0x61F44 0x1AC */
/* RODATA 0xB1850 */
extern unsigned int adv_page_time, mode_timer;
extern float light_direct, light_ambient, fog_ambient;
extern float adv_light_direct, adv_light_ambient, adv_fog_ambient, adv_light_direct_step, adv_light_ambient_step;
extern char ranking_text[];
extern void light_set_direct();
extern void light_set_ambient();

/* Takes the light in 64 frames to what it is behind the pages of the attract mode: 1.0 direct and
   0.3 all around. The step for the fog's light lies at the beginning of the line of text of the
   rankings, which are only drawn once the light is done. */
void adv_dim_light(void)
{
    if (adv_page_time == 0)
        return;
    if (mode_timer == adv_page_time + 0x40) {
        adv_light_direct = light_direct;
        adv_light_ambient = light_ambient;
        adv_fog_ambient = fog_ambient;
        adv_light_direct_step = (1.0 - light_direct) / 64.0;
        adv_light_ambient_step = (0.3 - light_ambient) / 64.0;
        *(float *)ranking_text = (0.3 - fog_ambient) / 64.0;
    } else if (adv_page_time <= mode_timer && mode_timer < adv_page_time + 0x40) {
        adv_light_direct += adv_light_direct_step;
        adv_light_ambient += adv_light_ambient_step;
        adv_fog_ambient += *(float *)ranking_text;
        light_set_direct(adv_light_direct);
        light_set_ambient(adv_light_ambient, adv_fog_ambient);
    } else if (mode_timer < adv_page_time) {
        light_set_direct(1.0);
        light_set_ambient(0.3, 0.3);
    }
}
