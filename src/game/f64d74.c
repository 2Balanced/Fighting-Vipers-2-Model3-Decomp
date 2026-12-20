/* FUNC 0x64D74 0x88 */
#include "stage.h"

extern Floor D_B1A38[];
extern unsigned char D_58FD9F;
extern float D_580D58;

extern void mtx_push(void);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

/* Draws the second floor, where a stage has one. */
void arena_draw_floor_2(void)
{
    if (D_B1A38[D_58FD9F].floor2 >= 0) {
        mtx_push();
        mtx_scale_x(D_580D58);
        mtx_scale_z(D_580D58);
        pmg_draw_model(D_B1A38[D_58FD9F].floor2);
        mtx_pop();
    }
}
