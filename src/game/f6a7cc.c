/* FUNC 0x6A7CC 0x158 */
#include "letter.h"

extern Letter D_B22B0[];
extern unsigned short D_21727C[], D_2195CC[], D_215800[];
extern unsigned char D_580B42;
extern signed char D_580B48, D_580B4C, D_580B4D, D_580B4E;
extern void draw_tiles();

/* Shows the finished name. */
void name_entry_show(void)
{
    if (D_580B42 != 0) {
        draw_tiles(D_21727C, 0x15, 5, 0x12, 0);
        draw_tiles(D_2195CC, 0x15, 0x15, 0x12, 0);
        draw_tiles(D_215800, 0x15, 0x25, 0x12, 0);
    } else {
        switch (D_580B48) {
        case 2:
            draw_tiles(D_B22B0[D_580B4E].small, 0x15, 0x25, 0x12, 0);
        case 1:
            draw_tiles(D_B22B0[D_580B4D].small, 0x15, 0x15, 0x12, 0);
        case 0:
            draw_tiles(D_B22B0[D_580B4C].small, 0x15, 5, 0x12, 0);
        }
    }
}
