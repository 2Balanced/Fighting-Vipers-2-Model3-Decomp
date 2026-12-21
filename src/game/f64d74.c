/* FUNC 0x64D74 0x88 */
#include "stage.h"

extern Floor arena_floors[];
extern unsigned char stage_no;
extern float arena_scale;

extern void mtx_push(void);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

/* Draws the second floor, where a stage has one. */
void arena_draw_floor_2(void)
{
    if (arena_floors[stage_no].floor2 >= 0) {
        mtx_push();
        mtx_scale_x(arena_scale);
        mtx_scale_z(arena_scale);
        pmg_draw_model(arena_floors[stage_no].floor2);
        mtx_pop();
    }
}
