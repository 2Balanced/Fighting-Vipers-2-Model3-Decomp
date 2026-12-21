/* FUNC 0x64CB0 0xC4 */
/* RODATA 0xB1CF8 */
#include "stage.h"

extern Floor arena_floors[];
extern unsigned char stage_no;
extern float arena_scale;

extern void mtx_push(void);
extern void mtx_move_y(float);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

/* Draws the floor. */
void arena_draw_floor(void)
{
    if (arena_floors[stage_no].floor >= 0) {
        mtx_push();
        switch (stage_no) {
        case 1:
            mtx_move_y(-0.018f);
            break;
        case 10:
        case 11:
            mtx_move_y(-0.01f);
            break;
        }
        mtx_scale_x(arena_scale);
        mtx_scale_z(arena_scale);
        pmg_draw_model(arena_floors[stage_no].floor);
        mtx_pop();
    }
}
