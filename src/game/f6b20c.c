/* FUNC 0x6B20C 0x154 */
/* RODATA 0xB25C0 */
#include "player.h"

register Player *g asm("r14");

extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_turn_y(short), mtx_turn_x(short);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_model(int);
extern void mtx_translate(float, float, float);

/* EMI's bear, worn like a backpack, and its head, which turns for the laser (motion 0xB64,
   KUMA_LASER_EP; kuma is a bear). */
void draw_emi_bear(void)
{
    short a = -0x4000;
    int b = -0x1000;
    int c;
    short n;

    if (g->in_film == 0) {
        if (g->armor_flag & 4) {
            g->chest_model = 0x553;
            c = 0x550;
        } else {
            g->chest_model = 0x552;
            c = 0x551;
        }
        if (g->mot_num == 0xB64) {
            n = g->mot_coma;
            if (n <= 0x1F)
                a += n * 0x1400;
            else if (n <= 0x2F)
                a = 0x4000;
            else
                a -= (n - 0x30) * 0xC00;
        } else
            a = -0x4000;
        mtx_push();
        mtx_load(g->mtx[0][1]);
        mtx_turn_y(0x4000);
        mtx_turn_x(0x4000);
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_translate(0.0f, 0.17f, -0.22f);
        mtx_turn_x(b);
        mtx_turn_y(a);
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(c);
        mtx_pop();
    }
}
