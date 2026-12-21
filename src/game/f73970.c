/* FUNC 0x73970 0x1C8 */
#include "player.h"
#include "scene.h"

/* The file this came from does not include the header that reserves r12 for `cur`, so
   one more register is free than usual; the loop pass counts them
   (demo_draw_fighter_things only). */
/* FLAGS -O2 -mcpu=603 -ffixed-44 -ffixed-45 -ffixed-52 -ffixed-53 -ffixed-54 -ffixed-55 -ffixed-56 -ffixed-57 -ffixed-58 -ffixed-59 -ffixed-60 -ffixed-61 -ffixed-62 -ffixed-63 -fcall-used-46 -fcall-used-47 -fcall-used-48 -fcall-used-49 -fcall-used-50 -fcall-used-51 */

extern unsigned char demo_state, demo_eight_bears, board_switches;
extern Scene *demo_scene;
extern Player *demo_fighter;
extern Thing *emi_eight_bears[];
extern float demo_obj_scale, demo_obj_xpos, demo_obj_ypos, demo_obj_zpos;
extern unsigned short demo_obj_xang, demo_obj_yang, demo_obj_zang;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_turn_z(int), mtx_turn_y(int), mtx_turn_x(int);
extern void model_set_texture_offset();
extern void pmg_draw_model();

/* Film: draws the models that go with the fighter of the scene. */
void demo_draw_fighter_things(void)
{
    Thing **p = demo_scene->more;

    if (demo_state == 0)
        return;
    if (demo_eight_bears != 0 && demo_scene->fighter == 0xB)
        p = emi_eight_bears;
    while (*p != 0) {
        mtx_push();
        mtx_identity();
        if (board_switches & 1) {
            mtx_translate((*p)->pos.x + demo_obj_xpos, (*p)->pos.y + demo_obj_ypos,
                          (*p)->pos.z + demo_obj_zpos);
            mtx_turn_z((*p)->zang + demo_obj_xang);
            mtx_turn_y((*p)->yang + demo_obj_yang);
            mtx_turn_x((*p)->xang + demo_obj_zang);
            {
                float s = (*p)->scale * demo_obj_scale;

                mtx_scale(s, s, s);
            }
        } else {
            mtx_translate((*p)->pos.x, (*p)->pos.y, (*p)->pos.z);
            mtx_turn_z((*p)->zang);
            mtx_turn_y((*p)->yang);
            mtx_turn_x((*p)->xang);
            {
                float s = (*p)->scale;

                mtx_scale(s, s, s);
            }
        }
        if ((*p)->by_fighter == 1)
            model_set_texture_offset(0, demo_fighter->no * 8, -1);
        pmg_draw_model((*p)->model);
        mtx_pop();
        p++;
    }
}
