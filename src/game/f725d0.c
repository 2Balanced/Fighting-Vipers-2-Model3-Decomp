/* FUNC 0x725D0 0x14C */
#include "camera.h"
#include "coli.h"
#include "player.h"
#include "task.h"

register Player *cur asm("r12");

extern Player *D_7511C, *D_75120;
extern Coli *D_75124;
extern Replay *D_75128;
extern Camera *D_7515C;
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

    task_stop(D_75128);
    task_stop(D_7511C);
    task_stop(D_75120);
    task_stop(D_7515C);
    a = D_7511C->chara;
    b = D_75120->chara;
    c = D_7511C->color;
    d = D_75120->color;
    ending_take_match();
    if (a != D_7511C->chara || c != D_7511C->color) {
        cur = D_7511C;
        player();
        player_load_textures(0);
    }
    if (b != D_75120->chara || d != D_75120->color) {
        cur = D_75120;
        player();
        player_load_textures(1);
    }
    ending_texture_wait = 0;
    ending_part_start = ending_load_start = vblank_count;
    D_75124->wall_break = 0;
    load_stage_record();
    send_stage_dspcc();
    play_stage_ambience();
    draw_staff_page(ending_page);
    ending_state++;
}
