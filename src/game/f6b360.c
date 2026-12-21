/* FUNC 0x6B360 0xDC */
/* RODATA 0xB2520 */
#include "player.h"

typedef struct {
    unsigned short model;               /* 0x0 */
    unsigned short bare;                /* 0x2 */
    unsigned int frame;                 /* 0x4 */
} Shape;

register Player *g asm("r14");

extern void mtx_push(void);
extern void mtx_load(float *);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* Seven pairs of models, with the upper armour and without it, and the frame of motion 0x942 from
   which on each is shown. The first one that fits is taken. Nothing calls the function. */
const Shape emi_bear_shapes[] = {
    {4842, 4843, 56},
    {4840, 4841, 48},
    {4846, 4847, 40},
    {4844, 4845, 16},
    {4846, 4847, 14},
    {4840, 4841, 10},
    {4842, 4843},
};

/* An older form of EMI's bear: body and head as one model, with the head turned in four ways, by the
   frame of motion 0x942 (KUMA_LASER). Nothing calls it. */
void draw_emi_bear_old(void)
{
    unsigned char i, idx = 0;

    if (g->in_film == 0) {
        if (g->mot_num == 0x942) {
            for (i = 0; i < 7; i++) {
                if (emi_bear_shapes[i].frame <= g->mot_coma) {
                    idx = i;
                    i = 7;
                }
            }
        }
        g->chest_model = (g->armor_flag & 4) ? emi_bear_shapes[idx].bare : emi_bear_shapes[idx].model;
        mtx_push();
        mtx_load(g->mtx[0][1]);
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}
