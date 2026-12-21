/* FUNC 0x6A360 0x46C */
/* DATA 0x279BFC */
#include "letter.h"
#include "pad.h"

extern const Letter letter_pictures[];
extern signed char name_letter_no, name_letter_step, name_letters[];
extern unsigned char who_plays, lightning_flags;
extern Pad player_pads[];
extern int ranking_entries, mode_timer;
extern void clear_layers_0_1(void), name_entry_draw(void), name_entry_done(void);
extern void draw_tiles();

extern unsigned short tiles_name_end[];
extern unsigned short tiles_name_back[];

unsigned short *name_last_choice_tiles[] = {tiles_name_end, tiles_name_back};

/* Chooses the letters with the stick and draws them. */
void name_entry_input(void)
{
    int pad = who_plays != 1;
    int lo = 0, hi = 0, b;

    name_letter_step = 0;
    if (player_pads[pad].repeated & 0x400)
        name_letter_step = 1;
    else if (player_pads[pad].repeated & 0x800)
        name_letter_step = -1;
    if (name_letter_step != 0)
        name_letters[name_letter_no] += name_letter_step;
    switch (name_letter_no) {
    case 0:
        lo = 0;
        hi = 0x28;
        break;
    case 1:
    case 2:
        lo = 0;
        hi = 0x29;
        break;
    case 3:
        lo = 0;
        hi = 1;
        break;
    }
    if (name_letters[name_letter_no] < lo)
        name_letters[name_letter_no] = hi;
    if (name_letters[name_letter_no] > hi)
        name_letters[name_letter_no] = lo;
    clear_layers_0_1();
    name_entry_draw();
    switch (name_letter_no) {
    case 0:
        draw_tiles(letter_pictures[name_letters[0]].large, 0xA, 5, 0x12, 0);
        break;
    case 1:
        draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[1]].large, 0xA, 0x15, 0x12, 0);
        break;
    case 2:
        draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[1]].small, 0x15, 0x15, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[2]].large, 0xA, 0x25, 0x12, 0);
        break;
    case 3:
        draw_tiles(letter_pictures[name_letters[0]].small, 0x15, 5, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[1]].small, 0x15, 0x15, 0x12, 0);
        draw_tiles(letter_pictures[name_letters[2]].small, 0x15, 0x25, 0x12, 0);
        draw_tiles(name_last_choice_tiles[name_letters[3]], 0xA, 0x35, 0x16, 0);
        break;
    }
    b = player_pads[pad].pressed;
    if (b & 0xE0) {
        if (name_letter_no == 3) {
            if (name_letters[name_letter_no] == 0) {
                name_entry_done();
                return;
            }
            name_letter_no = 2;
        } else {
            switch (letter_pictures[name_letters[name_letter_no]].letter) {
            case 0x40:
                name_entry_done();
                return;
            case 0x3C:
                name_letter_no--;
                break;
            default:
                name_letter_no++;
                name_letters[name_letter_no] = name_letters[name_letter_no - 1];
                if (name_letter_no == 3)
                    name_letters[3] = 0;
                break;
            }
        }
        if (!(ranking_entries & 8))
            lightning_flags = 3;
    } else if (b & 0x10) {
        if (name_letter_no > 0)
            name_letter_no--;
    }
    if (mode_timer == 0x80)
        name_entry_done();
}
