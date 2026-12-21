/* FUNC 0x50928 0x414 */
/* RODATA 0xA2380 */
/* DATA 0x274A10 */
#include "pad.h"
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");

extern MotionData CROM_MOTIONS[];
extern int mot_test_sync;
extern Pad player_pads[];
extern float mot_test_slow_step;
extern void player_run_motion(void), player_make_pose(void);
extern void mot_test_start(MotionTest *);

unsigned int mot_test_mode = 0;

/* The window MOT_TEST for one fighter: the motion runs once, over and over, by hand or slowly, or
   all motions follow each other (mot_test_mode). */
void mot_test_step_player(MotionTest *a, MotionTest *b, void (*fn)(void))
{
    MotionData *m = &CROM_MOTIONS[a->motion];

    a->length = *m[-1].length;
    switch (mot_test_mode) {
    case 0:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame < a->last) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        }
        break;
    case 1:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame <= a->last) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame >= b->last || b->frame == 1.0) {
            fn();
            mot_test_start(a);
        }
        break;
    case 2:
        if (player_pads[0].repeated & 0x40) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
        }
        if (a->frame <= a->last) {
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame > b->last || b->frame == 1.0) {
            fn();
            mot_test_start(a);
        }
        break;
    case 3:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame <= a->last) {
            a->frame += mot_test_slow_step;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame > b->last || b->frame == 1.0) {
            fn();
            mot_test_start(a);
        }
        break;
    case 4:
        if (player_pads[0].pressed & 0x40) {
            fn();
            mot_test_start(a);
        } else if (a->frame <= a->length) {
            a->frame += 1.0;
            g->mot_comaf = a->frame;
            g->mot_coma = a->frame;
            player_run_motion();
            player_make_pose();
        } else if (mot_test_sync == 0 || b->frame > b->length || b->frame == 1.0) {
            fn();
            if (a->motion > 1)
                a->motion--;
            mot_test_start(a);
        }
        break;
    }
}
