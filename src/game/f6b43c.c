/* FUNC 0x6B43C 0x84 */
/* RODATA 0xB2558 */
#include "player.h"

register Player *g asm("r14");

extern unsigned int debug_switches;
extern void mtx_push(void);
extern void mtx_load(float *);
extern void chest_step(void);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* HONEY's chest without the upper armour in 17 shapes, by chest_shape, which chest_step moves up and
   down. */
const unsigned short honey_chest_models[] = {
    1319, 1323, 1321, 1327, 1325, 1332, 1329, 1337, 1333, 1336, 1328, 1331, 1324, 1326, 1320,
    1322, 1318,
};

/* HONEY's chest without the upper armour, in the shape that chest_step has found. */
void draw_honey_chest(void)
{
    if (g->armor_flag & 4) {
        mtx_push();
        mtx_load(g->mtx[0][1]);
        if (!(debug_switches & 0x4000000))
            chest_step();
        g->chest_model = honey_chest_models[g->chest_shape];
        model_set_texture_offset(0, g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}
