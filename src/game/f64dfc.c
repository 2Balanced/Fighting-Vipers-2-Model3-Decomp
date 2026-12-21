/* FUNC 0x64DFC 0xDC */
#include "stage.h"

extern Floor D_B1A38[];
extern int D_B1C34[];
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

    if (D_B1A38[stage_no].post >= 0) {
        mtx_push();
        mtx_scale_x(arena_scale);
        mtx_scale_z(arena_scale);
        for (; i <= 3; i++) {
            if (arena_view_bits & D_B1C34[i])
                pmg_draw_model(D_B1A38[stage_no].post);
            mtx_turn_y(0x4000);
        }
        mtx_pop();
    }
}
