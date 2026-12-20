/* FUNC 0x64DFC 0xDC */
#include "stage.h"

extern Floor D_B1A38[];
extern int D_B1C34[];
extern unsigned char D_58FD9F;
extern float D_580D58;
extern int D_581738;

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

    if (D_B1A38[D_58FD9F].post >= 0) {
        mtx_push();
        mtx_scale_x(D_580D58);
        mtx_scale_z(D_580D58);
        for (; i <= 3; i++) {
            if (D_581738 & D_B1C34[i])
                pmg_draw_model(D_B1A38[D_58FD9F].post);
            mtx_turn_y(0x4000);
        }
        mtx_pop();
    }
}
