/* FUNC 0x73330 0x2E4 */
/* RODATA 0xB4280 */
#include "cloth.h"
#include "player.h"
#include "scene.h"
#include "task.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern short demo_frame;
extern Player *demo_fighter, *demo_next_fighter;
extern unsigned char demo_cut_no, adv_no_clear, board_switches, stage_no;
extern int demo_text_next, demo_text_count, demo_text_clock, demo_text_moving, demo_text_x, demo_text_step,
    demo_text_y;
extern int demo_text_frames, demo_text_no, buttons_held;
extern Wind *osage_ptr;
extern Task *cloth0_ptr, *cloth1_ptr;
extern void player_run_motion(void), player_make_pose(void), clear_text_layer(void), load_stage_record(void);
extern void draw_ending_text(unsigned char, short, short);
extern void demo_move_text(int);

/* Film: one frame of a scene with its text. */
void demo_show_frame(Scene *s)
{
    unsigned short *t = s->cuts;
    int hit;
    Slide *r;

    g = cur = demo_fighter;
    g2 = demo_next_fighter;
    g->mot_comaf = g->mot_coma = demo_frame;
    player_run_motion();
    player_make_pose();
    hit = 0;
    if (demo_frame >= t[demo_cut_no]) {
        demo_cut_no++;
        hit = 1;
    }
    r = &s->slides[demo_text_next];
    if (adv_no_clear == 0)
        clear_text_layer();
    if (demo_text_count != 0) {
        if (demo_text_clock == r->at) {
            demo_text_moving = 0xF;
            demo_text_x = r->x;
            demo_text_y = r->y;
            demo_text_frames = r->frames;
            demo_text_no = r->text;
            demo_text_step = r->step;
            demo_text_next++;
        }
        if (demo_text_frames > 0) {
            demo_text_frames--;
            draw_ending_text(demo_text_no, demo_text_x, demo_text_y);
        }
        if (demo_text_moving > 0) {
            demo_text_moving--;
            demo_move_text(demo_text_step);
        }
    }
    demo_text_clock++;
    if (demo_frame == 1 || hit) {
        osage_ptr->flag |= 0xC;
        cloth0_ptr->flag |= 4;
        cloth1_ptr->flag |= 4;
        if (s->fighter == 6 && demo_cut_no == 2) {
            stage_no = 0x16;
            load_stage_record();
        }
    }
    if (board_switches & 0x80) {
        if (buttons_held & 1)
            demo_frame += 4;
        else if (buttons_held & 2)
            demo_frame -= 4;
        else
            demo_frame++;
        if (demo_frame < 0)
            demo_frame = 0;
    } else
        demo_frame++;
}
