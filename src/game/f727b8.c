/* FUNC 0x727B8 0x110 */
#include "camera.h"
#include "player.h"
#include "task.h"

extern Player *D_7511C, *D_75120;
extern Replay *D_75128;
extern Camera *D_7515C;
extern unsigned char round_end, sko_camera_track, ending_winner;
extern unsigned char stage_no, sko_state, hide_stage, ending_state, ending_page;
extern int vblank_count, ending_replay_start;
extern void replay(void), camera_draw_view(void);
extern void task_start(void *, void (*)(void));
extern void clear_layers_0_2(void), clear_layer_2_copy(void);
extern void draw_course_title(unsigned char, unsigned char);

/* Ending: starts the replay of the match. */
void ending_start_replay(void)
{
    task_start(D_75128, replay);
    task_start(D_7515C, camera_draw_view);
    hide_stage = 0;
    ending_replay_start = vblank_count;
    clear_layers_0_2();
    clear_layer_2_copy();
    if (ending_winner != 0)
        draw_course_title(ending_page, D_7511C->chara);
    else
        draw_course_title(ending_page, D_75120->chara);
    if (round_end == 3) {
        D_7515C->cam_mode = 0x1A;
        sko_state = 3;
        sko_camera_track = stage_no - 13;
    } else {
        D_7515C->cam_mode = 0xA;
        sko_state = 0;
    }
    ending_state++;
}
