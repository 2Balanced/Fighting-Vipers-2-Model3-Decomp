/* FUNC 0x72E8C 0x238 */
/* RODATA 0xB4274 */
#include "camera.h"
#include "pad.h"
#include "player.h"
#include "scene.h"

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern unsigned char demo_scene_no, demo_show_light_axes, demo_state, stage_no, demo_eight_bears;
extern int demo_text_next, demo_text_clock, demo_text_moving, demo_text_frames, demo_text_no, demo_text_step;
extern short demo_frame;
extern int layer_priority, game_flags, stage_draw_flags, demo_track, demo_text_count, layer_2_requested,
    tile_colors_requested;
extern float demo_height, stage_h;
extern Scene demo_scenes;
extern Player *player0_ptr, *player1_ptr, *demo_fighter, *demo_next_fighter;
extern Camera *camera_ptr;
extern Pad player_pads[2];
extern char layer_2[];
extern int TILE_COLORS[];
extern char TILE_RAM[];
extern void player_place(signed char type, float x, float y, float z, short f_c);
extern void player(void), load_stage_record(void), clear_text_layer(void), load_demo_tiles(void);
extern void demo_load_fighter(Scene *, Player *), demo_set_motion(Scene *, Player *),
    demo_start_objects(Scene *);
extern void fill_word_block(void *, int, int);

/* Film: the first scene. */
void demo_start(void)
{
    Scene *s = &demo_scenes;
    int n = 0;

    demo_scene_no = 0;
    demo_text_next = n;
    demo_text_clock = n;
    demo_text_moving = n;
    demo_text_frames = n;
    demo_text_no = n;
    demo_text_step = n;
    demo_show_light_axes = 0;
    demo_frame = 1;
    demo_state = 2;
    layer_priority = 0x300;
    game_flags |= 0x20;
    stage_draw_flags = 1;
    demo_fighter = player0_ptr;
    demo_next_fighter = player1_ptr;
    g = demo_fighter;
    g->flag = 0;
    g2 = demo_next_fighter;
    g2->flag = 0;
    camera_ptr->track_frame = 0;
    camera_ptr->cam_mode = 0x1C;
    demo_track = (int)s->track;
    demo_height = s->height;
    demo_text_count = s->nSlides;
    player_place(demo_fighter->no, 0, s->height, 0, 0);
    cur = demo_fighter;
    player();
    stage_no = s->stage;
    load_stage_record();
    stage_h = s->ground;
    demo_load_fighter(s, demo_next_fighter);
    demo_set_motion(s, demo_fighter);
    demo_start_objects(s);
    if (player_pads[0].held == 0x20 && player_pads[1].held == 0x20)
        demo_eight_bears = 1;
    else
        demo_eight_bears = 0;
    clear_text_layer();
    load_demo_tiles();
    fill_word_block(layer_2, 0x800, 0);
    fill_word_block(TILE_RAM, 0x10, 0xF0F0F0F);
    TILE_COLORS[15] = 0;
    layer_2_requested = 1;
    tile_colors_requested = 1;
}
