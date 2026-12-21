/* RODATA 0xB41F0 */
/* DATA 0x2928DC */
#include "scene.h"

/* Scenes of the attract mode

   Each scene of demo_scenes shows one fighter with a motion of its own. With it come the
   objects that move (a helicopter with its rotors, or eight of them), more models, the light of
   each cut, the frames of the cuts, the pictures that slide in and the track of the camera.
   great_bm_groups and ac_carrier_groups are the moving objects of the stages GREAT_BM and
   AC_CARRIER. */

typedef unsigned short Motion;     /* number of a motion, include/motions.inc */

extern Track scene_0_track[];
extern Track scene_1_track[];
extern Track scene_2_track[];
extern Track scene_3_track[];
extern Track scene_4_track[];
extern Track scene_5_track[];
extern Track scene_6_track[];
extern Track scene_7_track[];
extern Track scene_8_track[];
extern Track scene_9_track[];
extern Track scene_10_track[];
extern Track scene_11_track[];
extern Track scene_12_track[];
extern Track scene_13_track[];
extern Track scene_14_track[];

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

unsigned int D_293A94[] = {0x10000000, 0x1C000000};

unsigned char billboard_request = 0;
