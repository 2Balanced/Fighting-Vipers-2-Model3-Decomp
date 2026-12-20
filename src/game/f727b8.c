/* FUNC 0x727B8 0x110 */
#include "camera.h"
#include "player.h"
#include "task.h"

extern Player *D_7511C, *D_75120;
extern Replay *D_75128;
extern Camera *D_7515C;
extern unsigned char D_581452, D_581887, D_580DA4;
extern unsigned char D_58FD9F, D_58FDA3, D_58FDA7, D_58FDB4, D_58FDB5;
extern int D_5819F8, D_58FD8C;
extern void replay(void), camera_draw_view(void);
extern void task_start(void *, void (*)(void));
extern void clear_layers_0_2(void), clear_layer_2_copy(void);
extern void draw_course_title(unsigned char, unsigned char);

/* Ending: starts the replay of the match. */
void ending_start_replay(void)
{
    task_start(D_75128, replay);
    task_start(D_7515C, camera_draw_view);
    D_58FDA7 = 0;
    D_58FD8C = D_5819F8;
    clear_layers_0_2();
    clear_layer_2_copy();
    if (D_580DA4 != 0)
        draw_course_title(D_58FDB5, D_7511C->chara);
    else
        draw_course_title(D_58FDB5, D_75120->chara);
    if (D_581452 == 3) {
        D_7515C->cam_mode = 0x1A;
        D_58FDA3 = 3;
        D_581887 = D_58FD9F - 13;
    } else {
        D_7515C->cam_mode = 0xA;
        D_58FDA3 = 0;
    }
    D_58FDB4++;
}
