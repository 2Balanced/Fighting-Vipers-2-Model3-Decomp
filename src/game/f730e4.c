/* FUNC 0x730E4 0x24C */
/* RODATA 0xB4278 */
#include "camera.h"
#include "player.h"
#include "scene.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char demo_scene_no, demo_cut_no, demo_state, stage_no;
extern int demo_text_next, demo_text_clock, demo_text_moving, demo_text_frames, demo_text_no;
extern short demo_frame, demo_scene_frames;
extern int demo_track, demo_text_count, mode_timer;
extern float demo_height, stage_h;
extern Scene demo_scenes[];
extern Scene *demo_scene;
extern Player *demo_fighter, *demo_next_fighter;
extern Camera *camera_ptr;
extern int *osage_ptr;
extern void player_place(signed char type, float x, float y, float z, short f_c);
extern void player(void), load_stage_record(void), draw_logo(void), demo_swap_fighters(void);
extern void demo_load_fighter(Scene *, Player *), demo_set_motion(Scene *, Player *),
    demo_start_objects(Scene *), demo_show_frame(Scene *);

/* Film: shows the scene, or goes on to the next one; wound back, to the one before. */
void demo_play(void)
{
    Scene *s, *q;

    s = demo_scene = &demo_scenes[demo_scene_no];
    demo_scene_frames = s->frames;
    if (demo_frame < demo_scene_frames && demo_frame > 0) {
        demo_show_frame(s);
        return;
    }
    g->flag = 0;
    g2->flag = 0;
    if (demo_frame > 0) {
        demo_frame = 1;
        q = s + 1;
        demo_scene_no++;
    } else if (demo_scene_no > 1) {
        q = s - 1;
        demo_scene_no--;
        demo_frame = q->frames;
    } else {
        q = demo_scenes;
        demo_scene_no = 0;
        demo_frame = q->frames;
    }
    if (q->end == -1) {
        demo_state = 3;
        mode_timer = 0xCC;
        draw_logo();
        return;
    }
    if (q->fighter != 0xF) {
        if (s->fighter != q->fighter) {
            demo_swap_fighters();
            demo_height = q->height;
            player_place(demo_fighter->no, 0, demo_height, 0, 0);
            demo_load_fighter(q, demo_next_fighter);
            cur = demo_fighter;
            player();
            if (q->fighter == 0xB) {
                demo_fighter->in_film = 1;
                *osage_ptr |= 2;
            }
        }
        demo_set_motion(q, demo_fighter);
    }
    demo_cut_no = 0;
    demo_text_next = 0;
    demo_text_clock = 0;
    demo_text_moving = 0;
    demo_text_frames = 0;
    demo_text_no = 0;
    camera_ptr->track_frame = 0;
    demo_text_count = q->nSlides;
    demo_track = (int)q->track;
    stage_no = q->stage;
    load_stage_record();
    stage_h = q->ground;
    demo_start_objects(q);
    demo_show_frame(q);
}
