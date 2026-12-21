/* FUNC 0x6C230 0xEC */
/* RODATA 0xB26F8 */
#include "stage.h"

extern unsigned char stage_no;
extern Ground ground_layer_1[], ground_layer_2[];
extern char ground_clip_1[], ground_clip_2[];
extern void ground_find_visible(int, char *, float, float);
extern void ground_draw_visible(int, char *);

/* Draws what lies around the ring, the ground and what stands on it, as far as it is in view: two
   layers of 6 x 6 squares. */
void draw_ground(void)
{
    if (ground_layer_1[stage_no].size > 0.1) {
        ground_find_visible(6, ground_clip_1, ground_layer_1[stage_no].size, ground_layer_1[stage_no].margin);
        ground_draw_visible((int)ground_layer_1[stage_no].models, ground_clip_1);
    }
    if (ground_layer_2[stage_no].size > 0.1) {
        ground_find_visible(6, ground_clip_2, ground_layer_2[stage_no].size, ground_layer_2[stage_no].margin);
        ground_draw_visible((int)ground_layer_2[stage_no].models, ground_clip_2);
    }
}
