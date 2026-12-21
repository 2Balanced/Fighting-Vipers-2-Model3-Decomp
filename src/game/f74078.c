/* FUNC 0x74078 0x1D0 */
#include "skeleton.h"

extern int debug_switches;
extern unsigned char stage_no, round_no;
extern unsigned short harrier_sound_0_frame;
extern short harrier_sound_1_frame;
extern void object_make_pose(Object *);
extern void sound_play_game();
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void pmg_draw_model();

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
