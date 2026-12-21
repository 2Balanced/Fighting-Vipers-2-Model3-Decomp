/* FUNC 0x6A7CC 0x158 */
#include "letter.h"

extern Letter letter_pictures[];
extern unsigned short tiles_letter_f[], tiles_letter_v[], tiles_letter_2[];
extern unsigned char name_rude;
extern signed char name_letter_no, name_letters[];
extern void draw_tiles();

/* Shows the finished name. */
void name_entry_show(void)
{
    if (name_rude != 0) {
        draw_tiles(tiles_letter_f, 0x15, 5, 0x12, 0);
        draw_tiles(tiles_letter_v, 0x15, 0x15, 0x12, 0);
        draw_tiles(tiles_letter_2, 0x15, 0x25, 0x12, 0);
    } else {
        switch (name_letter_no) {
        case 2:
            draw_tiles(letter_pictures[name_letters[2]].small, 0x15, 0x25, 0x12, 0);
        case 1:
            draw_tiles(letter_pictures[name_letters[1]].small, 0x15, 0x15, 0x12, 0);
        case 0:
            draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        }
    }
}
