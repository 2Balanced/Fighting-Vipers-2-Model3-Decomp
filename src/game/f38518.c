/* FUNC 0x38518 0x220 */
#include "camera.h"

extern Camera *camera_ptr;
extern int game_para_disp, tile_colors_requested;
extern unsigned char sub_mode, billboard_request, sko_glow_step, round_end;
extern void clear_text_layer(void), clear_layer_2_copy(void), clear_layers_0_2(void), draw_fight_status(void);

/* Main mode GAME_DSP: sets by the sub mode what is shown during a fight. */
void game_disp_game(void)
{
    if (camera_ptr->cam_mode == 3)
        game_para_disp |= 0x4000;
    else
        game_para_disp &= ~0x4000;
    switch (sub_mode) {
    case 0:
    case 1:
        billboard_request = 7;
        tile_colors_requested = 1;
        game_para_disp |= 0x2000;
        return;
    case 6:
        sko_glow_step = 0;
    case 4:
        billboard_request = 7;
        tile_colors_requested = 1;
        return;
    case 8:
        clear_layers_0_2();
        clear_layer_2_copy();
        game_para_disp &= ~0x2000;
        game_para_disp |= 0x400;
        break;
    case 9:
        clear_layers_0_2();
        game_para_disp = 0x41F;
        break;
    case 11:
        clear_text_layer();
        game_para_disp |= 0x20;
        game_para_disp &= ~0x400;
        break;
    case 13:
        clear_text_layer();
        if (round_end == 3) {
            billboard_request = 5;
            game_para_disp = 0;
        } else {
            billboard_request = 3;
            game_para_disp |= 0x100;
        }
        return;
    case 15:
        clear_text_layer();
        game_para_disp = 0x200;
        return;
    case 17:
        clear_text_layer();
        game_para_disp = 0x80;
        billboard_request = 8;
        return;
    case 19:
        clear_text_layer();
        game_para_disp &= ~0x280;
        game_para_disp |= 0x2000;
        return;
    }
    draw_fight_status();
}
