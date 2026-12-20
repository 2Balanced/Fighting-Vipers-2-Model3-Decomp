/* FUNC 0x5CA28 0x18C */
/* RODATA 0xB11A8 */
#include "stage.h"

extern unsigned char D_581892;
extern Stage *D_58FD90;
extern float D_580D54;
extern void fog_set_scroll(float, float);
extern void light_set_ambient(float, float);
extern void fog_set(int, int, int, float, float, float);
extern void pmg_new_node(void), clear_layer_2(void), clear_layer_2_copy(void), picture_fade_end(void);

/* One step of a fade. 1: the picture vanishes in white fog, then layer 2 is cleared. 2: it comes out
   of the stage's fog again, and the light of the stage is restored; nothing asks for that. */
void picture_fade_step(void)
{
    Stage *o = D_58FD90;

    switch (D_581892) {
    case 1:
        fog_set_scroll(0, D_580D54);
        light_set_ambient(1.0f, 1.0f);
        fog_set(0xFF, 0xFF, 0xFF, D_580D54, 0, 0);
        pmg_new_node();
        D_580D54 += 0.1;
        if (D_580D54 > 1.0) {
            D_581892 = 0;
            clear_layer_2();
            clear_layer_2_copy();
        }
        break;
    case 2:
        fog_set_scroll(0, D_580D54);
        light_set_ambient(o->ambient, o->fog_ambient);
        fog_set(o->fog_r, o->fog_g, o->fog_b, D_580D54, 0, 0);
        pmg_new_node();
        D_580D54 -= 0.1;
        if (D_580D54 <= 0.0)
            picture_fade_end();
        break;
    }
}
