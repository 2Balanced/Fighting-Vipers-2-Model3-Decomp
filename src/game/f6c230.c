/* FUNC 0x6C230 0xEC */
/* RODATA 0xB26F8 */
#include "stage.h"

extern unsigned char stage_no;
extern Ground D_75E5C[], D_75FA0[];
extern char ground_clip_1[], ground_clip_2[];
extern void ground_find_visible(int, char *, float, float);
extern void ground_draw_visible(int, char *);

/* Draws what lies around the ring, the ground and what stands on it, as far as it is in view: two
   layers of 6 x 6 squares. */
void draw_ground(void)
{
    if (D_75E5C[stage_no].size > 0.1) {
        ground_find_visible(6, ground_clip_1, D_75E5C[stage_no].size, D_75E5C[stage_no].margin);
        ground_draw_visible((int)D_75E5C[stage_no].models, ground_clip_1);
    }
    if (D_75FA0[stage_no].size > 0.1) {
        ground_find_visible(6, ground_clip_2, D_75FA0[stage_no].size, D_75FA0[stage_no].margin);
        ground_draw_visible((int)D_75FA0[stage_no].models, ground_clip_2);
    }
}
