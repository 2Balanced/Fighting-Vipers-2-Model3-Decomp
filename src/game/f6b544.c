/* FUNC 0x6B544 0x84 */
/* RODATA 0xB259C */
#include "player.h"

register Player *g asm("r14");

extern unsigned int debug_switches;
extern void mtx_push(void);
extern void mtx_load(char *);
extern void chest_step(void);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* JANE's chest without the upper armour in 17 shapes, by chest_shape, which chest_step moves up and
   down. */
const unsigned short jane_chest_models[] = {
    1471, 1475, 1473, 1479, 1477, 1483, 1481, 1486, 1484, 1485, 1480, 1482, 1476, 1478, 1472,
    1474, 1470, 0,
};

/* JANE's chest without the upper armour, in the shape that chest_step has found. */
void draw_jane_chest(void)
{
    if (g->armor_flag & 4) {
        mtx_push();
        mtx_load(g->mtx[0][1]);
        if (!(debug_switches & 0x4000000))
            chest_step();
        g->chest_model = jane_chest_models[g->chest_shape];
        model_set_texture_offset(0, (signed char)g->no << 3, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}
