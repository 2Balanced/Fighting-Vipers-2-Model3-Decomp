/* FUNC 0x6B1B4 0x58 */
#include "player.h"

register Player *g asm("r14");

extern void mtx_push(void);
extern void mtx_load(void *);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* A model at the hips. Nothing calls it. */
void player_draw_extra_hip(void)
{
    char buf[0x20];

    mtx_push();
    mtx_load(g->mtx[0][13]);
    if (g->in_film == 0) {
        model_set_texture_offset(0, g->no * 8, -1);
        pmg_draw_model(g->chest_model);
    }
    mtx_pop();
}
