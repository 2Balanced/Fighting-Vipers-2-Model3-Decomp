/* FUNC 0x5CBB4 0x98 */
/* RODATA 0xB11C8 */
#include "stage.h"

extern unsigned char picture_fade_kind;
extern Stage *cur_stage;
extern void fog_set_scroll(float, float);
extern void light_set_direct(float);
extern void light_set_ambient(float, float);
extern void fog_set(int, int, int, float, float, float);
extern void pmg_new_node(void);

/* Ends a fade: the light and the fog of the stage. */
void picture_fade_end(void)
{
    Stage *p;

    picture_fade_kind = 0;
    fog_set_scroll(0.0f, 0.0f);
    p = cur_stage;
    light_set_direct(p->light);
    light_set_ambient(p->ambient, p->fog_ambient);
    fog_set(p->fog_r, p->fog_g, p->fog_b, p->fog_density, p->fog_attenuation, p->fog_density);
    pmg_new_node();
}
