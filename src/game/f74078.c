/* FUNC 0x74078 0x1D0 */
#include "skeleton.h"

extern int D_591D14;
extern unsigned char D_58FD9F, D_581456;
extern unsigned short D_292918;
extern short D_29291A;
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
    if (!(D_591D14 & 0x4000000)) {
        if (p->frame < p->length)
            p->frame++;
        else if (D_58FD9F != 2 || D_581456 != 2)
            p->frame = 1;
        else
            p->frame = p->length;
        if (D_58FD9F == 2 && D_581456 == 2) {
            int n = p->frame;
            int t = D_292918;

            if (n == t || n == t + 10 || n == t + 20 || n == t + 25 || n == t + 30
                || n == t + 35 || n == t + 40 || n == t + 50 || n == t + 70 || n == t + 90)
                sound_play_game(0xA02E0F);
            if (n == D_29291A) {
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
