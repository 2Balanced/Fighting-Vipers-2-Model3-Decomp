/* FUNC 0x38518 0x220 */
#include "camera.h"

extern Camera *D_7515C;
extern int D_58FD5C, D_274634;
extern unsigned char D_58FD99, D_293A9C, D_279653, D_581452;
extern void clear_text_layer(void), clear_layer_2_copy(void), clear_layers_0_2(void), draw_fight_status(void);

/* Main mode GAME_DSP: sets by the sub mode what is shown during a fight. */
void game_disp_game(void)
{
    if (D_7515C->cam_mode == 3)
        D_58FD5C |= 0x4000;
    else
        D_58FD5C &= ~0x4000;
    switch (D_58FD99) {
    case 0:
    case 1:
        D_293A9C = 7;
        D_274634 = 1;
        D_58FD5C |= 0x2000;
        return;
    case 6:
        D_279653 = 0;
    case 4:
        D_293A9C = 7;
        D_274634 = 1;
        return;
    case 8:
        clear_layers_0_2();
        clear_layer_2_copy();
        D_58FD5C &= ~0x2000;
        D_58FD5C |= 0x400;
        break;
    case 9:
        clear_layers_0_2();
        D_58FD5C = 0x41F;
        break;
    case 11:
        clear_text_layer();
        D_58FD5C |= 0x20;
        D_58FD5C &= ~0x400;
        break;
    case 13:
        clear_text_layer();
        if (D_581452 == 3) {
            D_293A9C = 5;
            D_58FD5C = 0;
        } else {
            D_293A9C = 3;
            D_58FD5C |= 0x100;
        }
        return;
    case 15:
        clear_text_layer();
        D_58FD5C = 0x200;
        return;
    case 17:
        clear_text_layer();
        D_58FD5C = 0x80;
        D_293A9C = 8;
        return;
    case 19:
        clear_text_layer();
        D_58FD5C &= ~0x280;
        D_58FD5C |= 0x2000;
        return;
    }
    draw_fight_status();
}
