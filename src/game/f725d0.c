/* FUNC 0x725D0 0x14C */
#include "camera.h"
#include "coli.h"
#include "player.h"
#include "task.h"

register Player *cur asm("r12");

extern Player *player0_ptr, *player1_ptr;
extern Coli *coli_ptr;
extern Replay *replay_ptr;
extern Camera *camera_ptr;
extern int ending_load_start, ending_part_start, ending_texture_wait, vblank_count;
extern unsigned char ending_state, ending_page;
extern void task_stop(void *);
extern void ending_take_match(void), player(void), load_stage_record(void), send_stage_dspcc(void),
    play_stage_ambience(void);
extern void player_load_textures();
extern void draw_staff_page(int);

/* Ending: loads fighters and stage of the next match shown. */
void ending_load_match(void)
{
    int a, b, c, d;

    task_stop(replay_ptr);
    task_stop(player0_ptr);
    task_stop(player1_ptr);
    task_stop(camera_ptr);
    a = player0_ptr->chara;
    b = player1_ptr->chara;
    c = player0_ptr->color;
    d = player1_ptr->color;
    ending_take_match();
    if (a != player0_ptr->chara || c != player0_ptr->color) {
        cur = player0_ptr;
        player();
        player_load_textures(0);
    }
    if (b != player1_ptr->chara || d != player1_ptr->color) {
        cur = player1_ptr;
        player();
        player_load_textures(1);
    }
    ending_texture_wait = 0;
    ending_part_start = ending_load_start = vblank_count;
    coli_ptr->wall_break = 0;
    load_stage_record();
    send_stage_dspcc();
    play_stage_ambience();
    draw_staff_page(ending_page);
    ending_state++;
}
