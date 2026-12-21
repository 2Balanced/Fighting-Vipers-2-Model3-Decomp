/* FUNC 0x72DA0 0x1670 */
/* RODATA 0xB41F0 */
/* DATA 0x2928C4 */

/* The film of the attract mode */

#include "scene.h"
#include "camera.h"
#include "pad.h"
#include "player.h"
#include "cloth.h"
#include "task.h"
#include "skeleton.h"

register Player *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

/* Scenes of the attract mode

   Each scene of demo_scenes shows one fighter with a motion of its own. With it come the
   objects that move (a helicopter with its rotors, or eight of them), more models, the light of
   each cut, the frames of the cuts, the pictures that slide in and the track of the camera.
   great_bm_groups and ac_carrier_groups are the moving objects of the stages GREAT_BM and
   AC_CARRIER. */

typedef unsigned short Motion;     /* number of a motion, include/motions.inc */

typedef struct {
    float m[4][3];              /* rotation rows, then the translation row (0x24) */
} Mtx;

extern float light_pulse_step, demo_height, stage_h, demo_light_direct, demo_light_ambient;
extern float fighter_light_intensity, heli_info_x, heli_info_y, heli_info_z;
extern unsigned char demo_state, billboard_request, demo_scene_no, demo_cut_no, demo_show_light_axes;
extern unsigned char stage_no, board_switches, round_no;
extern Track scene_0_track[], scene_1_track[], scene_2_track[], scene_3_track[], scene_4_track[];
extern Track scene_5_track[], scene_6_track[], scene_7_track[], scene_8_track[], scene_9_track[];
extern Track scene_10_track[], scene_11_track[], scene_12_track[], scene_13_track[], scene_14_track[];
extern unsigned int D_293A94[];
extern int heli_info_no, demo_text_next, demo_text_count, demo_text_clock, demo_text_moving;
extern int demo_text_frames, demo_text_no, demo_text_step, layer_priority, stage_draw_flags, demo_track;
extern int layer_2_requested, tile_colors_requested, TILE_COLORS[], tex_send_flag, mode_timer, demo_text_x;
extern int demo_text_y, buttons_held, debug_switches, game_flags;
extern short demo_frame, demo_scene_frames, demo_light_xang, demo_light_yang, light_yang, light_xang;
extern Camera *camera_ptr;
extern Pad player_pads[2];
extern char layer_2[], TILE_RAM[], demo_light_dir[];
extern Task *cloth0_ptr, *cloth1_ptr;
extern Node *moving_object_nodes[];
extern MotionData CROM_MOTIONS[];
extern Player *demo_fighter, *demo_next_fighter, *player0_ptr, *player1_ptr;
extern Scene *demo_scene;
extern Object *heli_info_object, *moving_objects[8];
extern unsigned short heli_main_rotor, heli_tail_rotor;
extern Wind *osage_ptr;

extern void player_place(signed char type, float x, float y, float z, short f_c);
extern void player(void);
extern void load_stage_record(void);
extern void clear_text_layer(void);
extern void load_demo_tiles(void);
extern void fill_word_block(void *, int, int);
extern void draw_logo(void);
extern void player_run_motion(void);
extern void player_make_pose(void);
extern void draw_ending_text(unsigned char, short, short);
extern void player_load_textures(int, Player *);
extern void start_move(unsigned short);
extern void motion_unpack(unsigned short);
extern void weapon_unpack_motion(void);
extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_turn_z(int);
extern void model_set_texture_offset();
extern void pmg_draw_model();
extern void demo_draw_far_lights(void);
extern void draw_light_axes(void);
extern void skeleton_build(int, int, Node *, int);
extern void skeleton_set_parents(Node *, Node *);
extern void object_unpack_motion(Object *, unsigned short);
extern void sound_play_game();
extern void mtx_vec_to(void *, float, float, float);
extern int atan2_angle(float, float);
extern void mtx_load(void *);
extern void mtx_turn_x(short);
extern void mtx_turn_y(short);
extern void object_make_pose(Object *);

void demo_start();
void demo_wait();
void demo_play();
void demo_title();
void demo_load_fighter(Scene *, Player *);
void demo_set_motion(Scene *, Player *);
void demo_start_objects(Scene *);
void demo_swap_fighters(void);
void demo_show_frame(Scene *);
void demo_move_text(int);
void demo_set_light(Scene *);
void demo_end(void);
void object_draw(Object *p);

char light_cursor_text[4] = "\034";

/* The routines of the demo's five states. */
void (*demo_states[])(void) = {demo_start, demo_wait, demo_play, demo_title, demo_end};

/* The names of the demo's states, for the debug windows. */
char *demo_state_names[] = {"adv_demo_init", "adv_demo_wait", "adv_demo_main", "adv_demo_title",
    "adv_demo_exit"};

/* While switch 1 of the board is on, the models of a scene can be moved with the debug window:
   size, place and angles, and the ambient light. */
float demo_obj_scale = 1.0;

float demo_obj_xpos = 0;

float demo_obj_ypos = 0;

float demo_obj_zpos = 0;

float demo_adj_amb = 0.5;

unsigned short demo_obj_xang = 0;

unsigned short demo_obj_yang = 59072;

unsigned short demo_obj_zang = 0;

/* How fast the two rotors of a helicopter turn. */
unsigned short heli_main_speed = 4096;

unsigned short heli_tail_speed = 3072;

unsigned short heli_yang[] = {0, 0, 0};

unsigned char adv_no_clear = 0;

char adv_demo_next = 0;

/* Hidden: 1 when both players hold KICK while the attract mode starts. Then emi_eight_bears is
   shown with EMI instead of scene_7_more: eight of these models instead of one. */
unsigned char demo_eight_bears = 0;

unsigned short harrier_sound_0_frame = 180;

short harrier_sound_1_frame = 1300;

unsigned char children_1_2_3[] = {1, 2, 3, 0};

/* The helicopter: the body, its two rotors and the searchlight. */
Joint helicopter_joints[] = {
    {"c_heri", 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 3, children_1_2_3},
    {"y_roter", 1, 0, 0, 0.3, 4.0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"z_roter", 1, 0, 0, -16.800001, 1.85, -0.8, 0, 0, 0, 1.0, 1.0, 1.0},
    {"c_serch", 1, 0, 0, 5.0, -3.3, 0, 0, 0, 0, 1.0, 1.0, 1.0},
};

/* The same at three tenths of the size. */
Joint small_helicopter_joints[] = {
    {"c_heri", 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 3, children_1_2_3},
    {"y_roter", 1, 0, 0, 0.09, 1.2, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"z_roter", 1, 0, 0, -5.04, 0.555, -0.24, 0, 0, 0, 1.0, 1.0, 1.0},
    {"c_serch", 1, 0, 0, 1.5, -0.99, 0, 0, 0, 0, 1.0, 1.0, 1.0},
};

/* What moves in the stage AC_CARRIER, with a fan where the helicopter has its rotor. */
Joint ac_carrier_joints[] = {
    {"c_heri", 0, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0, 3, children_1_2_3},
    {"fun", 1, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"non1", 1, 0, 0, 0.000001, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
    {"non2", 1, 0, 0, 0, 0, 0, 0, 0, 0, 1.0, 1.0, 1.0},
};

/* Models: the helicopter with and without the searchlight, then what moves in the stage
   AC_CARRIER. */
short helicopter_models[] = {1814, 1839, 1835, 5188, 0, 1814, 1839, 1835, 0, 1714, 0, 0};

/* What moves in each scene, here in the one without a fighter. */
Group scene_6_group = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {2922 /* DEMO_HELI_B */}};

Group scene_1_group = {1, {helicopter_models}, {small_helicopter_joints}, {0.3},
    {2920 /* DEMO_CHARY_HS */}};

Group scene_2_group = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {2923 /* DEMO_JANE_H */}};

Group scene_5_group = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {2921 /* DEMO_GRACE_H */}};

Group scene_10_group = {1, {helicopter_models}, {small_helicopter_joints}, {0.3},
    {2924 /* DEMO_MAHLER_HS */}};

Group scene_3_group = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {2925 /* DEMO_PICKY_H */}};

Group scene_12_group = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {2926 /* DEMO_RAX_H */}};

Group scene_0_group = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {2935 /* DEMO_TOKIO_H */}};

Group scene_4_group = {7, {helicopter_models, helicopter_models, helicopter_models},
    {helicopter_joints, helicopter_joints, helicopter_joints}, {1.0, 1.0, 1.0},
    {2798 /* DEMO_HELI_A_01 */, 2799 /* DEMO_HELI_A_02 */, 2800 /* DEMO_HELI_A_03 */}};

Group scene_7_group = {255,
    {helicopter_models, helicopter_models, helicopter_models, helicopter_models, helicopter_models,
     helicopter_models, helicopter_models, helicopter_models},
    {helicopter_joints, helicopter_joints, helicopter_joints, helicopter_joints, helicopter_joints,
     helicopter_joints, helicopter_joints, helicopter_joints}, {1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0},
    {2927 /* DEMO_TECH_H01 */, 2928 /* DEMO_TECH_H02 */, 2929 /* DEMO_TECH_H03 */,
     2930 /* DEMO_TECH_H04 */, 2931 /* DEMO_TECH_H05 */, 2932 /* DEMO_TECH_H06 */,
     2933 /* DEMO_TECH_H07 */, 2934 /* DEMO_TECH_H08 */}};

/* The stage GREAT_BM has one of these two. */
Group great_bm_group_0 = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {3000 /* HAN1_HEL */}};

Group great_bm_group_1 = {1, {helicopter_models}, {helicopter_joints}, {1.0}, {3001 /* HAN2_HEL */}};

/* The stage AC_CARRIER has one of these two. */
Group ac_carrier_group_0 = {1, {helicopter_models + 9}, {ac_carrier_joints}, {1.0},
    {3003 /* ST_ACC_HAR_POSI2 */}};

Group ac_carrier_group_1 = {1, {helicopter_models + 9}, {ac_carrier_joints}, {1.0},
    {3002 /* ST_ACC_HAR_POSI */}};

/* By the lowest bit of the frame's number when a set starts. */
Group *great_bm_groups[] = {&great_bm_group_0, &great_bm_group_1, &great_bm_group_1, &great_bm_group_1};

/* The first when round_no is 2, otherwise the second. */
Group *ac_carrier_groups[] = {&ac_carrier_group_0, &ac_carrier_group_1, &ac_carrier_group_1,
    &ac_carrier_group_1};

/* Models that belong to a scene: the place, the size, 1 for the colours of the player, the model
   and its angles. */
Thing scene_11_things_0 = {-139.7, 93.0, -65.1, 1.0, 0, 1815, 59906, 21546, 23025};

Thing scene_13_things_0 = {-2.0, 530.0, 1322.7, 1.7, 0, 5187};

Thing emi_bear_0 = {9.52, 172.4, 104.06, 1.0, 1, 1487, 0, 32768};

Thing emi_bear_1 = {8.52, 172.4, 104.06, 0.6, 1, 1487, 0, 34816};

Thing emi_bear_2 = {7.52, 172.4, 103.66, 0.4, 1, 1487, 4096, 8192};

Thing emi_bear_3 = {11.5, 172.4, 104.06, 0.4, 1, 1487};

Thing emi_bear_4 = {12.0, 172.4, 103.06, 0.6, 1, 1487, 16384, 17408, 16384};

Thing emi_bear_5 = {11.0, 172.4, 103.06, 1.0, 1, 1487, 0, 49152};

Thing emi_bear_6 = {11.52, 172.4, 103.06, 1.0, 1, 1487, 0, 59392};

Thing emi_bear_7 = {8.52, 172.4, 102.06, 4.0, 1, 1487, 0, 32768};

/* No models. */
Thing *no_things[9] = {0};

/* Behind SANMAN. */
Thing *scene_11_things[9] = {&scene_11_things_0};

/* Behind HONEY. */
Thing *scene_13_things[9] = {&scene_13_things_0};

/* Beside EMI. */
Thing *scene_7_more[9] = {&emi_bear_0};

Thing *emi_two_bears[] = {&emi_bear_0, &emi_bear_1};

Thing *emi_three_bears[] = {&emi_bear_0, &emi_bear_1, &emi_bear_2};

Thing *emi_four_bears[] = {&emi_bear_0, &emi_bear_1, &emi_bear_2, &emi_bear_3};

Thing *emi_five_bears[] = {&emi_bear_0, &emi_bear_1, &emi_bear_2, &emi_bear_3, &emi_bear_4};

Thing *emi_six_bears[] = {&emi_bear_0, &emi_bear_1, &emi_bear_2, &emi_bear_3, &emi_bear_4,
    &emi_bear_5};

Thing *emi_seven_bears[] = {&emi_bear_0, &emi_bear_1, &emi_bear_2, &emi_bear_3, &emi_bear_4,
    &emi_bear_5, &emi_bear_6};

/* All eight, for demo_eight_bears. */
Thing *emi_eight_bears[] = {
    &emi_bear_0, &emi_bear_1, &emi_bear_2, &emi_bear_3, &emi_bear_4, &emi_bear_5, &emi_bear_6,
    &emi_bear_7, 0,
};

/* One more of them each time; nothing uses these lists. */
Thing **emi_bear_lists[] = {scene_7_more, emi_two_bears, emi_three_bears, emi_four_bears,
    emi_five_bears, emi_six_bears, emi_seven_bears, emi_eight_bears};

/* Nothing slides in. */
Slide scene_8_slides = {15};

/* The name of the fighter slides in from the right or from the left. */
Slide scene_0_slides = {3, 62, 3, -4, 102, 100};

Slide scene_1_slides = {10, -28, 35, 4, 102, 100};

Slide scene_2_slides = {5, 62, 3, -4, 102, 100};

Slide scene_3_slides = {7, -28, 35, 4, 102, 100};

Slide scene_5_slides = {0, 62, 35, -4, 102, 100};

Slide scene_7_slides = {11, 62, 3, -4, 102, 100};

Slide scene_9_slides = {1, -28, 3, 4, 307, 100};

Slide scene_10_slides = {8, -28, 35, 4, 102, 100};

Slide scene_11_slides = {4, 62, 35, -4, 102, 100};

Slide scene_12_slides = {2, 62, 3, -4, 307, 100};

Slide scene_13_slides = {6, -28, 35, 4, 307, 100};

/* Four texts one after the other. */
Slide scene_4_slides[] = {
    {22, 0, 0, 0, 0, 140},
    {23, 0, 0, 0, 154, 140},
    {24, 0, 0, 0, 307, 140},
    {25, 0, 0, 0, 460, 140},
};

Slide scene_6_slides[] = {
    {26, 0, 0, 0, 0, 140},
    {27, 0, 0, 0, 154, 140},
    {28, 0, 0, 0, 307, 140},
    {29, 0, 0, 0, 460, 140},
};

/* No light of its own. */
Light scene_4_lights = {0};

/* The light of each cut: its direction as two angles, and the ambient light. */
Light scene_0_lights[] = {
    {28672, -16384, 0.1},
    {-4096, -16384, 0.25},
    {-8192, -12288, 0.8},
};

Light scene_1_lights[] = {
    {-20480, 0, 0.15},
    {20480, 0, 0.6},
    {-20480, 12288, 0.2},
};

Light scene_2_lights[] = {
    {-12288, 8192, 0.2},
    {4096, 24576, 0.8},
    {0, 24576, 0.35},
};

Light scene_3_lights[] = {
    {-20480, -24576, 0.35},
    {-12288, 8192, 0.2},
    {1024, 4096, 0.15},
};

Light scene_5_lights[] = {
    {-4096, 28672, 0.45},
    {-22528, 20480, 0.45},
    {-8192, 20480, 0.8},
};

Light scene_7_lights[] = {
    {-4096, 20480, 0.45},
    {-4096, 14336, 0.4},
};

Light scene_8_lights[] = {
    {10240, 16384, 0.15},
    {0, 26624, 0.15},
    {0, -6144, 0.15},
    {28672, -32768, 0.15},
    {-24576, -16384, 0.15},
    {6144, -20480, 0.15},
    {-10240, 20480, 0.15},
    {22528, -24576, 0.15},
    {-32768, -26624, 0.15},
};

Light scene_9_lights[] = {
    {-30720, -16384, 0.4},
    {-6144, -26624, 0.5},
};

Light scene_10_lights[] = {
    {-4096, -28672, 0.35},
    {28672, -20480, 0.4},
    {-20480, 18432, 0.4},
};

Light scene_11_lights = {0, -12288, 0.25};

Light scene_12_lights[] = {
    {-20480, -28672, 0.4},
    {-30720, 22784, 0.4},
    {-24576, 28672, 0.7},
};

Light scene_13_lights[] = {
    {-26624, 16384, 0.25},
    {-26624, 16384, 0.5},
    {-24576, -12288},
};

Light scene_14_lights = {-12288, -12288, 0.25};

/* The frames of the cuts, a list for each scene, ended by 999. */
short scene_4_cuts = 999;

short scene_0_cuts[] = {39, 78, 999};

short scene_1_cuts[] = {39, 78, 999};

short scene_3_cuts[] = {58, 131, 999};

short scene_2_cuts[] = {78, 142, 999};

short scene_5_cuts[] = {102, 174, 999};

short scene_7_cuts[] = {102, 999};

short scene_8_cuts[] = {6, 12, 18, 24, 51, 57, 63, 77, 999};

short scene_9_cuts[] = {205, 999};

short scene_12_cuts[] = {110, 341, 999};

short scene_10_cuts[] = {81, 158, 999};

short scene_13_cuts[] = {102, 307, 999};

/* The scenes, in the order they are shown. */
Scene demo_scenes[] = {
    {0, no_things, no_things, &scene_0_group, scene_0_lights, scene_0_cuts, &scene_0_slides,
     1, 204, 3, 10, 2594 /* DEMO_TOKIO */, 21, 999.99, 0, scene_0_track},
    {0, no_things, no_things, &scene_1_group, scene_1_lights, scene_1_cuts, &scene_1_slides,
     1, 204, 10, 5, 2825 /* DEMO_CHARY */, 23, 999.99, 0, scene_1_track},
    {0, no_things, no_things, &scene_2_group, scene_2_lights, scene_2_cuts, &scene_2_slides,
     1, 204, 5, 7, 2827 /* DEMO_JANE */, 21, 999.99, -4.1, scene_2_track},
    {0, no_things, no_things, &scene_3_group, scene_3_lights, scene_3_cuts, &scene_3_slides,
     1, 204, 7, 0, 2902 /* DEMO_PICKY_EP */, 21, -0.8, 0, scene_3_track},
    {0, no_things, no_things, &scene_4_group, &scene_4_lights, &scene_4_cuts, scene_4_slides,
     4, 613, 15, 15, 0, 21, 999.99, 0, scene_4_track},
    {0, no_things, no_things, &scene_5_group, scene_5_lights, scene_5_cuts, &scene_5_slides,
     1, 204, 0, 11, 2826 /* DEMO_GRACE */, 21, -0.02, 0, scene_5_track},
    {0, no_things, no_things, &scene_6_group, &scene_4_lights, &scene_4_cuts, scene_6_slides,
     4, 613, 15, 15, 0, 21, 999.99, 0, scene_6_track},
    {0, no_things, scene_7_more, &scene_7_group, scene_7_lights, scene_7_cuts, &scene_7_slides,
     1, 204, 11, 13, 2831 /* DEMO_TECHNO */, 21, 999.99, -3.72, scene_7_track},
    {0, no_things, no_things, 0, scene_8_lights, scene_8_cuts, &scene_8_slides,
     0, 102, 13, 1, 2592 /* DEMO_KARN */, 19, 999.99, 0, scene_8_track},
    {0, no_things, no_things, 0, scene_9_lights, scene_9_cuts, &scene_9_slides,
     1, 409, 1, 8, 2589 /* DEMO_BAHN */, 20, -0.01, 0, scene_9_track},
    {0, no_things, no_things, &scene_10_group, scene_10_lights, scene_10_cuts, &scene_10_slides,
     1, 204, 8, 4, 2828 /* DEMO_MAHLER */, 23, 999.99, 0, scene_10_track},
    {0, scene_11_things, no_things, 0, &scene_11_lights, &scene_4_cuts, &scene_11_slides,
     1, 204, 4, 2, 2830 /* DEMO_SANMAN */, 23, 999.99, 0, scene_11_track},
    {0, no_things, no_things, &scene_12_group, scene_12_lights, scene_12_cuts, &scene_12_slides,
     1, 409, 2, 6, 2829 /* DEMO_RAX */, 21, -192.34, 0, scene_12_track},
    {0, scene_13_things, no_things, 0, scene_13_lights, scene_13_cuts, &scene_13_slides,
     1, 409, 6, 9, 2979 /* DEMO_HONEY_EP */, 21, 999.99, -4.1, scene_13_track},
    {0, no_things, no_things, 0, &scene_14_lights, &scene_4_cuts, &scene_8_slides,
     0, 102, 9, 15, 2590 /* DEMO_BM */, 25, 999.99, 0, scene_14_track},
    {-1, 0, 0, 0, 0, 0, 0, 0, 0, 15, 15},
};

/* Sets the film of the attract mode back to its start. */
void demo_init(void)
{
    demo_scene_no = 0;
    demo_cut_no = 0;
    heli_info_no = 0;
    demo_text_next = 0;
    demo_text_count = 0;
    demo_text_clock = 0;
    demo_text_moving = 0;
    demo_text_frames = 0;
    demo_text_no = 0;
    demo_text_step = 0;
    demo_frame = 1;
    demo_state = 0;
    demo_scene = (int)demo_scenes;
    demo_fighter = player0_ptr;
    demo_next_fighter = player1_ptr;
    heli_info_object = (*(int *)&moving_objects);
}

/* Runs the film of the attract mode. */
void demo_step(void)
{
    demo_states[demo_state]();
}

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

/* Film: waits for the textures. */
void demo_wait(void)
{
    if (tex_send_flag != 0)
        return;
    demo_state = 2;
}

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
                *((int *)osage_ptr) |= 2;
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

/* Film: loads the fighter of the scene after this one. */
void demo_load_fighter(Scene *s, Player *d)
{
    if (s->end != -1) {
        d->chara = s->next;
        d->color = 0;
        player_load_textures((unsigned char)d->no, d);
    }
}

/* Film: the motion of the fighter in this scene. */
void demo_set_motion(Scene *a, Player *b)
{
    if (a->end == -1)
        return;
    b->mot_num = a->motion;
    b->motd_leng = a->frames;
    b->mot_coma = 1;
    b->mot_comaf = 1.0f;
    start_move(a->motion);
    motion_unpack(a->motion);
    if (b->weapon_flag & 0x20)
        weapon_unpack_motion();
    player_run_motion();
    player_make_pose();
}

/* Film, the state adv_demo_title: waits for the timer, then ends the film. */
void demo_title(void)
{
    if (mode_timer <= 0) {
        demo_state = 4;
        demo_end();
    }
}

/* Film: ends; the camera goes back to the fight. osage_ptr->flag is read before the store to
   game_flags: GCC 2.7 assumes a struct field never overlaps a plain global, so it may schedule
   it there. As `*(int *)p` the load would have to wait. */
void demo_end(void)
{
    camera_ptr->cam_mode = 5;
    game_flags &= ~0x20;
    osage_ptr->flag &= ~2;
    g->flag = 0;
    g2->flag = 0;
}

/* Film: the fighter loaded ahead is now the one shown. */
void demo_swap_fighters(void)
{
    int t;

    ((int)g) = demo_next_fighter;
    t = demo_fighter;
    demo_fighter = ((int)g);
    ((int)g2) = t;
    demo_next_fighter = ((int)g2);
}

/* Film: draws the things of the scene. */
void demo_draw_things(void)
{
    Scene *st = demo_scene;
    Thing **p = st->things;

    for (; *p != 0; p++) {
        if (st->fighter == 6 && demo_frame <= 0x68)
            break;
        mtx_push();
        mtx_identity();
        if (board_switches & 1) {
            mtx_translate((*p)->pos.x + demo_obj_xpos, (*p)->pos.y + demo_obj_ypos,
                          (*p)->pos.z + demo_obj_zpos);
            mtx_turn_z((*p)->zang + demo_obj_xang);
            mtx_turn_y((*p)->yang + demo_obj_yang);
            mtx_turn_x((*p)->xang + demo_obj_zang);
            {
                float s = (*p)->scale * demo_obj_scale;

                mtx_scale(s, s, s);
            }
        } else {
            mtx_translate((*p)->pos.x, (*p)->pos.y, (*p)->pos.z);
            mtx_turn_z((*p)->zang);
            mtx_turn_y((*p)->yang);
            mtx_turn_x((*p)->xang);
            {
                float s = (*p)->scale;

                mtx_scale(s, s, s);
            }
        }
        if ((*p)->by_fighter == 1)
            model_set_texture_offset(0, demo_fighter->no * 8, -1);
        pmg_draw_model((*p)->model);
        mtx_pop();
    }
    if ((st->stage == 0x15 || st->stage == 0x16) && st->fighter != 6)
        demo_draw_far_lights();
    demo_set_light(st);
    if (demo_show_light_axes != 0)
        draw_light_axes();
}

/* Film: draws the models that go with the fighter of the scene.

   The braces around demo_obj_xpos are surely not the original's: no other form found gives its code in
   a file that keeps r12, r14 and r15 for cur, g and g2, as this one does (MATCHING.md,
   "Stand-ins"). */
void demo_draw_fighter_things(void)
{
    Thing **p = demo_scene->more;

    if (demo_state == 0)
        return;
    if (demo_eight_bears != 0 && demo_scene->fighter == 0xB)
        p = emi_eight_bears;
    while (*p != 0) {
        mtx_push();
        mtx_identity();
        if (board_switches & 1) {
            mtx_translate((*p)->pos.x + ({ demo_obj_xpos; }), (*p)->pos.y + demo_obj_ypos,
                          (*p)->pos.z + demo_obj_zpos);
            mtx_turn_z((*p)->zang + demo_obj_xang);
            mtx_turn_y((*p)->yang + demo_obj_yang);
            mtx_turn_x((*p)->xang + demo_obj_zang);
            {
                float s = (*p)->scale * demo_obj_scale;

                mtx_scale(s, s, s);
            }
        } else {
            mtx_translate((*p)->pos.x, (*p)->pos.y, (*p)->pos.z);
            mtx_turn_z((*p)->zang);
            mtx_turn_y((*p)->yang);
            mtx_turn_x((*p)->xang);
            {
                float s = (*p)->scale;

                mtx_scale(s, s, s);
            }
        }
        if ((*p)->by_fighter == 1)
            model_set_texture_offset(0, demo_fighter->no * 8, -1);
        pmg_draw_model((*p)->model);
        mtx_pop();
        p++;
    }
}

/* Film: the moving objects of a scene. */
void demo_start_objects(Scene *p)
{
    Group *q = p->group;
    int flags = q->which;
    int *a = q->joints;
    int *b = q->models;
    float *f = q->scale;
    unsigned short *c = q->motion;
    int mask = q != 0;
    int i;

    for (i = 0; i < 8; i++, c++, b++, a++, mask <<= 1) {
        Object *o = moving_objects[i];

        if (flags & mask) {
            o->on = 1;
            o->frame = 1;
            o->joints = *a;
            o->models = *b;
            o->scale = *f;
            o->motion = *c;
            o->length = p->frames;
            skeleton_build(0, 4, moving_object_nodes[i], (int)o->joints);
            skeleton_set_parents(moving_object_nodes[i], 0);
            object_unpack_motion(o, *c);
        } else
            o->on = 0;
    }
}

/* Film: moves and draws the moving objects of the scene. */
void demo_draw_objects(void)
{
    Scene *sc = demo_scene;
    int i;

    heli_main_rotor += heli_main_speed;
    heli_tail_rotor += heli_tail_speed;
    if (sc->fighter == 5 && demo_cut_no == 2)
        return;
    for (i = 0; i < 8; i++) {
        Object *p = moving_objects[i];
        short *m;
        float s;

        if (p->on == 0)
            continue;
        p->frame = demo_frame;
        object_make_pose(p);
        mtx_push();
        m = p->models;
        s = p->scale;
        mtx_load(p->mtx[0]);
        mtx_scale(s, s, s);
        pmg_draw_model(m[0]);
        mtx_load(p->mtx[1]);
        mtx_scale(s, s, s);
        pmg_draw_model(m[1]);
        mtx_load(p->mtx[2]);
        mtx_scale(s, s, s);
        pmg_draw_model(m[2]);
        if (m[3] > 0) {
            int show = 1;

            if ((sc->fighter == 3 && demo_frame > 0x4D) || (sc->fighter == 0 && demo_frame > 0xAD)
                || (sc->fighter == 2 && demo_frame > 0x154)
                || (sc->fighter == 8 && demo_frame >= 0x51 && demo_frame <= 0x9D)
                || (sc->fighter == 10 && demo_frame >= 0x27 && demo_frame <= 0x4D)
                || (sc->fighter == 7 &&
                ((demo_frame >= 0x3A && demo_frame <= 0x4A) || (demo_frame >= 0x83 && demo_frame <= 0xCC))))
                show = 0;
            if (show) {
                mtx_load(p->mtx[3]);
                mtx_scale(s, s, s);
                pmg_draw_model(m[3]);
            }
        }
        mtx_pop();
    }
}

/* Sets up the moving objects of a stage, up to eight: joints, models and motion of each. */
void stage_start_objects(Group *a)
{
    int f = a->which;
    int *p = a->joints;
    int *q = a->models;
    unsigned short *h = a->motion;
    int mask = 1;
    int i;

    for (i = 0; i < 8; i++, h++, q++, p++, mask <<= 1) {
        Object *o = moving_objects[i];

        if (f & mask) {
            unsigned short n;
            MotionData *m = &CROM_MOTIONS[*h];

            n = *m[-1].length;
            o->on = 1;
            o->frame = 1;
            o->joints = *p;
            o->models = *q;
            o->motion = *h;
            o->length = n;
            skeleton_build(0, 4, moving_object_nodes[i], (int)o->joints);
            skeleton_set_parents(moving_object_nodes[i], 0);
            object_unpack_motion(o, *h);
        } else
            o->on = 0;
    }
}

/* Moves and draws the moving objects of the stage. */
void stage_draw_objects(void)
{
    int i;
    int *p;

    heli_main_rotor += heli_main_speed;
    heli_tail_rotor += heli_tail_speed;
    for (i = 0; i < 8; i++) {
        p = moving_objects[i];
        if (*p != 0)
            object_draw(p);
    }
}

/* One moving object: the next frame of its motion, its sounds in one stage, its models. */
void object_draw(Object *p)
{
    short *q;
    float (*m)[12];
    int i;

    object_make_pose(p);
    if (!(debug_switches & 0x4000000)) {
        if (p->frame < p->length)
            p->frame++;
        else if (stage_no != 2 || round_no != 2)
            p->frame = 1;
        else
            p->frame = p->length;
        if (stage_no == 2 && round_no == 2) {
            int n = p->frame;
            int t = harrier_sound_0_frame;

            if (n == t || n == t + 10 || n == t + 20 || n == t + 25 || n == t + 30
                || n == t + 35 || n == t + 40 || n == t + 50 || n == t + 70 || n == t + 90)
                sound_play_game(0xA02E0F);
            if (n == harrier_sound_1_frame) {
                sound_play_game(0xA02E10);
                sound_play_game(0xA02E10);
                sound_play_game(0xA02E10);
            }
        }
    }
    mtx_push();
    q = p->models;
    m = p->mtx;
    for (i = 0; i < 4; i++, q++, m++) {
        if (*q <= 0)
            break;
        mtx_load(*m);
        pmg_draw_model(*q);
    }
    mtx_pop();
}

/* Film: the light of the scene. */
void demo_set_light(Scene *a)
{
    Light *r = &a->lights[demo_cut_no];

    mtx_push();
    mtx_identity();
    if (!(board_switches & 1)) {
        demo_light_direct = fighter_light_intensity;
        demo_light_ambient = r->ambient;
        mtx_turn_y(demo_light_yang = r->turn_y);
        mtx_turn_x(demo_light_xang = r->turn_x);
    } else {
        demo_light_direct = fighter_light_intensity;
        demo_light_ambient = demo_adj_amb;
        mtx_turn_y(demo_light_yang = demo_obj_yang);
        mtx_turn_x(demo_light_xang = demo_obj_xang);
    }
    mtx_vec_to(demo_light_dir, 0, 0, 1.0f);
    mtx_pop();
}

/* The light comes from the helicopter: light_yang is the direction from it to the middle,
   light_xang is fixed at 0x2000. The matrix is reached through a struct pointer: as a bare
   float[4][3] the offsets fold differently. */
void light_from_heli(void)
{
    Object *v = (*(Object **)&moving_objects);
    Mtx *m = &v->mtx[0];

    heli_info_object = v;
    light_yang = atan2_angle(-m->m[3][2], -m->m[3][0]);
    light_xang = 0x2000;
}

/* Film: moves the text sideways. */
void demo_move_text(int n)
{
    demo_text_x += n;
}

/* One frame of the window HELI_INFO: where the object is. */
void heli_info_step(void)
{
    Object *p;
    float *m;

    p = moving_objects[heli_info_no];
    heli_info_object = (int)p;
    m = p->mtx[0];
    heli_info_x = m[9];
    heli_info_y = m[10];
    heli_info_z = m[11];
}
