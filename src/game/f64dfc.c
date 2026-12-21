/* FUNC 0x64DFC 0xDC */
#include "stage.h"

extern Floor arena_floors[];
extern int corner_seen_bits[];
extern unsigned char stage_no;
extern float arena_scale;
extern int arena_view_bits;

extern void mtx_push(void);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_turn_y(int);
extern void mtx_pop(void);

/* Draws the posts in the corners. */
void arena_draw_posts(void)
{
    unsigned char i = 0;

    if (arena_floors[stage_no].post >= 0) {
        mtx_push();
        mtx_scale_x(arena_scale);
        mtx_scale_z(arena_scale);
        for (; i <= 3; i++) {
            if (arena_view_bits & corner_seen_bits[i])
                pmg_draw_model(arena_floors[stage_no].post);
            mtx_turn_y(0x4000);
        }
        mtx_pop();
    }
}
