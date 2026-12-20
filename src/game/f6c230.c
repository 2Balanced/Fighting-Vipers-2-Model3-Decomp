/* FUNC 0x6C230 0xEC */
/* RODATA 0xB26F8 */
#include "stage.h"

extern unsigned char D_58FD9F;
extern Ground D_75E5C[], D_75FA0[];
extern char D_48324C[], D_483188[];
extern void ground_find_visible(int, char *, float, float);
extern void ground_draw_visible(int, char *);

/* Draws what lies around the ring, the ground and what stands on it, as far as it is in view: two
   layers of 6 x 6 squares. */
void draw_ground(void)
{
    if (D_75E5C[D_58FD9F].size > 0.1) {
        ground_find_visible(6, D_48324C, D_75E5C[D_58FD9F].size, D_75E5C[D_58FD9F].margin);
        ground_draw_visible((int)D_75E5C[D_58FD9F].models, D_48324C);
    }
    if (D_75FA0[D_58FD9F].size > 0.1) {
        ground_find_visible(6, D_483188, D_75FA0[D_58FD9F].size, D_75FA0[D_58FD9F].margin);
        ground_draw_visible((int)D_75FA0[D_58FD9F].models, D_483188);
    }
}
