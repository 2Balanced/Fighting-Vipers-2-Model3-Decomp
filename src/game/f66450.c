/* FUNC 0x66450 0x15C */
/* RODATA 0xB1E88 */
#include "player.h"

register Player *g asm("r14");

extern short D_5813F4, D_5813F6;
extern float D_580D58;
extern int D_581738;
extern int D_B1C48[], D_B1C5C[];
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_mul(float *);
extern void mtx_scale_x(float), mtx_scale_z(float), mtx_move_z(float);
extern void mtx_turn_y(short);
extern void pmg_draw_model(int);

/* The shadows of the walls that still stand, by where the light comes from. */
void arena_draw_wall_shadows(void)
{
    unsigned char i;
    unsigned short a;

    mtx_push();
    mtx_identity();
    mtx_scale_x(D_580D58);
    mtx_scale_z(D_580D58);
    mtx_mul(g->shadow_mtx[0]);
    a = D_5813F6 + 0x4000;
    if (D_5813F4 + 0x4000 > 0x8000)
        mtx_turn_y(0x8000);
    for (i = 0; i < 4; i++) {
        if (!(D_581738 & D_B1C5C[i]) & (a < 0x8000)) {
            mtx_push();
            mtx_move_z(-6.0f);
            pmg_draw_model(0x773);
            if (!(D_581738 & D_B1C48[i]) & (a > 0x4000))
                pmg_draw_model(0x825);
            mtx_pop();
        }
        mtx_turn_y(0x4000);
        a -= 0x4000;
    }
    mtx_pop();
}
