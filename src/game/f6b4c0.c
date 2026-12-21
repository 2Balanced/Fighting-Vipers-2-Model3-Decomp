/* FUNC 0x6B4C0 0x84 */
/* RODATA 0xB257A */
#include "player.h"

register Player *g asm("r14");

extern unsigned int debug_switches;
extern void mtx_push(void);
extern void mtx_load(char *);
extern void chest_step(void);
extern void model_set_texture_offset(int, int, int);
extern void pmg_draw_model(unsigned short);
extern void mtx_pop(void);

/* GRACE's chest without the upper armour in 17 shapes, by chest_shape, which chest_step moves up and
   down. */
const unsigned short grace_chest_models[] = {
    1453, 1457, 1455, 1461, 1459, 1465, 1463, 1468, 1467, 1469, 1464, 1466, 1460, 1462, 1456,
    1458, 1454,
};

/* GRACE's chest without the upper armour, in the shape that chest_step has found. */
void draw_grace_chest(void)
{
    if (g->armor_flag & 4) {
        mtx_push();
        mtx_load(g->mtx[0][1]);
        if (!(debug_switches & 0x4000000))
            chest_step();
        g->chest_model = grace_chest_models[g->chest_shape];
        model_set_texture_offset(0, g->no * 8, -1);
        pmg_draw_model(g->chest_model);
        mtx_pop();
    }
}
