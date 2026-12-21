/* FUNC 0x74730 0x450 */
/* DATA 0x293A94 */

/* The billboard */

#include "scene.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

/* Scenes of the attract mode

   Each scene of demo_scenes shows one fighter with a motion of its own. With it come the
   objects that move (a helicopter with its rotors, or eight of them), more models, the light of
   each cut, the frames of the cuts, the pictures that slide in and the track of the camera.
   great_bm_groups and ac_carrier_groups are the moving objects of the stages GREAT_BM and
   AC_CARRIER. */

typedef unsigned short Motion;     /* number of a motion, include/motions.inc */

extern Track scene_0_track[], scene_1_track[], scene_2_track[], scene_3_track[], scene_4_track[];
extern Track scene_5_track[], scene_6_track[], scene_7_track[], scene_8_track[], scene_9_track[];
extern Track scene_10_track[], scene_11_track[], scene_12_track[], scene_13_track[], scene_14_track[];
extern char *demo_state_names[], adv_demo_next;
extern float demo_obj_scale, demo_obj_xpos, demo_obj_ypos, demo_obj_zpos, demo_adj_amb;
extern unsigned short demo_obj_xang, demo_obj_yang, demo_obj_zang, heli_main_speed, heli_tail_speed;
extern unsigned short heli_yang[], harrier_sound_0_frame;
extern unsigned char adv_no_clear, demo_eight_bears, children_1_2_3[], champion, round_winner;
extern unsigned char match_winner;
extern short harrier_sound_1_frame, helicopter_models[], scene_4_cuts, scene_0_cuts[], scene_1_cuts[];
extern short scene_3_cuts[], scene_2_cuts[], scene_5_cuts[], scene_7_cuts[], scene_8_cuts[];
extern short scene_9_cuts[], scene_12_cuts[], scene_10_cuts[], scene_13_cuts[];
extern Joint helicopter_joints[], small_helicopter_joints[], ac_carrier_joints[];
extern Group scene_6_group, scene_1_group, scene_2_group, scene_5_group, scene_10_group, scene_3_group;
extern Group scene_12_group, scene_0_group, scene_4_group, scene_7_group, great_bm_group_0;
extern Group great_bm_group_1, ac_carrier_group_0, ac_carrier_group_1, *great_bm_groups[];
extern Group *ac_carrier_groups[];
extern Thing scene_11_things_0, scene_13_things_0, emi_bear_0, emi_bear_1, emi_bear_2, emi_bear_3;
extern Thing emi_bear_4, emi_bear_5, emi_bear_6, emi_bear_7, *no_things[], *scene_11_things[];
extern Thing *scene_13_things[], *scene_7_more[], *emi_two_bears[], *emi_three_bears[], *emi_four_bears[];
extern Thing *emi_five_bears[], *emi_six_bears[], *emi_seven_bears[], *emi_eight_bears[];
extern Thing **emi_bear_lists[];
extern Slide scene_8_slides, scene_0_slides, scene_1_slides, scene_2_slides, scene_3_slides;
extern Slide scene_5_slides, scene_7_slides, scene_9_slides, scene_10_slides, scene_11_slides;
extern Slide scene_12_slides, scene_13_slides, scene_4_slides[], scene_6_slides[];
extern Light scene_4_lights, scene_0_lights[], scene_1_lights[], scene_2_lights[], scene_3_lights[];
extern Light scene_5_lights[], scene_7_lights[], scene_8_lights[], scene_9_lights[], scene_10_lights[];
extern Light scene_11_lights, scene_12_lights[], scene_13_lights[], scene_14_lights;
extern Scene demo_scenes[];
extern int win_streak;

int billboard_reset(void);
void billboard_clear_wins(int x);
void billboard_lamp_off(int x);

unsigned int unused_after_demo_scenes[] = {0x10000000, 0x1C000000};

unsigned char billboard_request = 0;

/* Clears the billboard when the program starts. */
int billboard_init(void)
{
    return billboard_reset();
}

/* Sends a byte to the billboard for long enough that it is seen. */
int billboard_write(int c)
{
    volatile unsigned char *p = (volatile unsigned char *)0xFE040010;
    int i;

    for (i = 0; i < 100000; i++)
        *p = c;
}

/* Clears everything on the billboard. */
int billboard_reset(void)
{
    billboard_clear_wins(2);
    billboard_lamp_off(2);
    return billboard_write(0x8f);
}

/* Takes the number of wins off: side 0, side 1 or both. */
void billboard_clear_wins(int x)
{
    if (x == 0) {
        billboard_write(0x1f);
        billboard_write(0x3f);
    } else {
        if (x != 1) {
            billboard_write(0x1f);
            billboard_write(0x3f);
        }
        billboard_write(0x5f);
        billboard_write(0x7f);
    }
}

/* Switches the lamps of one side or both off. */
void billboard_lamp_off(int x)
{
    if (x == 0) {
        billboard_write(0x97);
    } else {
        if (x != 1)
            billboard_write(0x97);
        billboard_write(0x9f);
    }
}

/* Switches the lamps of one side or both on. Nothing calls it. */
void billboard_lamp_on(int type)
{
    if (type == 0)
        billboard_write(0x90);
    else {
        if (type != 1)
            billboard_write(0x90);
        billboard_write(0x98);
    }
}

/* Lets the lamps of one side or both blink. */
void billboard_lamp_fast(int x)
{
    if (x == 0) {
        billboard_write(0x93);
    } else {
        if (x != 1)
            billboard_write(0x93);
        billboard_write(0x9b);
    }
}

/* Shows the number of wins of a side. */
void billboard_show_wins(int a, int b)
{
    int c, d;

    b %= 100;
    c = b % 10;
    d = (b - c) / 10;
    if (a == 0) {
        if (d == 0)
            d = 0x3f;
        else
            d += 0x20;
    } else {
        c += 0x40;
        if (d == 0)
            d = 0x7f;
        else
            d += 0x60;
    }
    billboard_write(c);
    billboard_write(d);
}

unsigned char billboard_blink = 0;

/* Does what the game asked of the billboard. */
void billboard_step(void)
{
    if (billboard_request == 0)
        return;
    switch (billboard_request) {
    case 1:
        billboard_reset();
        break;
    case 2:
        if (win_streak == 0) {
            billboard_write(0xA2);
            billboard_write(0xAA);
        } else if (champion == 1) {
            billboard_show_wins(0, win_streak);
            billboard_write(0xAA);
        } else {
            billboard_show_wins(1, win_streak);
            billboard_write(0xA2);
        }
        break;
    case 3:
        if (round_winner == 0)
            billboard_write(0x91);
        else if (round_winner == 1)
            billboard_write(0x99);
        break;
    case 4:
        billboard_clear_wins(2);
        if (billboard_blink == 0) {
            billboard_write(0xF2);
            billboard_write(0xF9);
        } else {
            billboard_write(0xF0);
            billboard_write(0xFA);
        }
        billboard_blink = billboard_blink == 0;
        break;
    case 5:
        billboard_lamp_fast(2);
        break;
    case 6:
        billboard_clear_wins(2);
        break;
    case 7:
        billboard_lamp_off(2);
        break;
    case 8:
        billboard_lamp_off(2);
        if (match_winner == 0)
            billboard_write(0x91);
        else if (match_winner == 1)
            billboard_write(0x99);
        if (win_streak == 0) {
            billboard_write(0xA2);
            billboard_write(0xAA);
        } else if (champion == 1) {
            billboard_show_wins(0, win_streak);
            billboard_write(0xAA);
        } else {
            billboard_show_wins(1, win_streak);
            billboard_write(0xA2);
        }
        break;
    }
    billboard_request = 0;
}
