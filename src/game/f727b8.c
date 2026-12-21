/* FUNC 0x727B8 0x110 */
#include "camera.h"
#include "player.h"
#include "task.h"

extern Player *player0_ptr, *player1_ptr;
extern Replay *replay_ptr;
extern Camera *camera_ptr;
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
    task_start(replay_ptr, replay);
    task_start(camera_ptr, camera_draw_view);
    hide_stage = 0;
    ending_replay_start = vblank_count;
    clear_layers_0_2();
    clear_layer_2_copy();
    if (ending_winner != 0)
        draw_course_title(ending_page, player0_ptr->chara);
    else
        draw_course_title(ending_page, player1_ptr->chara);
    if (round_end == 3) {
        camera_ptr->cam_mode = 0x1A;
        sko_state = 3;
        sko_camera_track = stage_no - 13;
    } else {
        camera_ptr->cam_mode = 0xA;
        sko_state = 0;
    }
    ending_state++;
}
