/* FUNC 0x5CA28 0x18C */
/* RODATA 0xB11A8 */
#include "stage.h"

extern unsigned char picture_fade_kind;
extern Stage *cur_stage;
extern float picture_fade_fog;
extern void fog_set_scroll(float, float);
extern void light_set_ambient(float, float);
extern void fog_set(int, int, int, float, float, float);
extern void pmg_new_node(void), clear_layer_2(void), clear_layer_2_copy(void), picture_fade_end(void);

/* One step of a fade. 1: the picture vanishes in white fog, then layer 2 is cleared. 2: it comes out
   of the stage's fog again, and the light of the stage is restored; nothing asks for that. */
void picture_fade_step(void)
{
    Stage *o = cur_stage;

    switch (picture_fade_kind) {
    case 1:
        fog_set_scroll(0, picture_fade_fog);
        light_set_ambient(1.0f, 1.0f);
        fog_set(0xFF, 0xFF, 0xFF, picture_fade_fog, 0, 0);
        pmg_new_node();
        picture_fade_fog += 0.1;
        if (picture_fade_fog > 1.0) {
            picture_fade_kind = 0;
            clear_layer_2();
            clear_layer_2_copy();
        }
        break;
    case 2:
        fog_set_scroll(0, picture_fade_fog);
        light_set_ambient(o->ambient, o->fog_ambient);
        fog_set(o->fog_r, o->fog_g, o->fog_b, picture_fade_fog, 0, 0);
        pmg_new_node();
        picture_fade_fog -= 0.1;
        if (picture_fade_fog <= 0.0)
            picture_fade_end();
        break;
    }
}
