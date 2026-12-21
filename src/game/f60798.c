/* FUNC 0x60798 0x59C */
/* RODATA 0xB1728 */
/* DATA 0x279690 */
#include "book.h"

extern unsigned short tiles_line_insert_coin[], tiles_line_credits[], tiles_line_waiting_jp[],
    tiles_line_waiting[], tiles_line_insert_more[], tiles_line_press_start[], tiles_line_free_play[];
extern Bookkeeping bookkeep;
extern int vblank_count;
extern unsigned char entry_players, chute_type, country, coin_setting_no;
extern signed char credit_to_start;
extern const signed char individual_settings[];
extern void draw_tiles();
extern void erase_tiles(short, short, short, short, short);
extern void draw_big_text(char *, short, short, short);
extern int sprintf(char *, const char *, ...);

unsigned char select_credits_step = 0;

/* The blinking messages on the free side during the choice: INSERT COIN(S), PRESS START BUTTON,
   credits or wins. */
void draw_select_credits(void)
{
    unsigned short x[2] = { 6, 0x24 };
    unsigned short x2[2] = { 6, 0x24 };
    char buf[4];
    unsigned char win[2] = { bookkeep.left[0], bookkeep.left[1] };
    unsigned short *spr[7] = { tiles_line_insert_coin, tiles_line_credits, tiles_line_waiting_jp,
        tiles_line_waiting, tiles_line_insert_more, tiles_line_press_start, tiles_line_free_play };
    int k = 0;
    int s;
    int side;

    if (entry_players & 1) {
        if (entry_players & 2)
            return;
        /* Dead: side is set again below. Some test like this stood here: without it the compiler sees that k is 0
           and loads the constant instead of copying k. Which one can't be read from the code any more. */
        if (entry_players == 1)
            side = 0;
        else if (entry_players == 2)
            side = 1;
        s = k;
    } else {
        s = (entry_players >> 1) & 1;
    }
    side = s ^ 1;
    if (!(vblank_count & 0x3F))
        select_credits_step++;
    if (select_credits_step > 2)
        select_credits_step = 0;
    if (chute_type == 0) {
        if (win[0] == 0) {
            switch (select_credits_step) {
            case 0:
                k = 0;
                break;
            case 1:
                k = 1;
                break;
            case 2:
                if (country == 0)
                    k = 2;
                else
                    k = 3;
                break;
            }
        } else if (win[0] < credit_to_start) {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 4;
                break;
            case 2:
                k = 1;
                break;
            }
        } else {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 5;
                break;
            case 2:
                k = 1;
                break;
            }
        }
        if (coin_setting_no == 0x1B) {
            switch (select_credits_step) {
            case 0:
                k = 5;
                break;
            case 1:
            case 2:
                k = 6;
                break;
            }
        }
        if ((vblank_count & 0x1F) <= 0x18) {
            draw_tiles(spr[k], 0x2F, x[side], 0x2D, 0);
            if (k == 1) {
                sprintf(buf, "%d", win[0]);
                draw_big_text(buf, x2[side] + 0x10, 0x2D, 4);
                if (credit_to_start > 1) {
                    if (country != 1) {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x11, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                    } else {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x13, 0x2D, 4);
                    }
                }
            }
        } else {
            erase_tiles(0x14, 2, x[side], 0x2D, 0);
        }
    } else {
        if (win[side] == 0) {
            switch (select_credits_step) {
            case 0:
                k = 0;
                break;
            case 1:
                k = 1;
                break;
            case 2:
                if (country == 0)
                    k = 2;
                else
                    k = 3;
                break;
            }
        } else if (win[side] < credit_to_start) {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 4;
                break;
            case 2:
                k = 1;
                break;
            }
        } else {
            switch (select_credits_step) {
            case 0:
            case 1:
                k = 5;
                break;
            case 2:
                k = 1;
                break;
            }
        }
        if (individual_settings[(signed char)coin_setting_no] == 0x1B) {
            switch (select_credits_step) {
            case 0:
                k = 5;
                break;
            case 1:
            case 2:
                k = 6;
                break;
            }
        }
        if ((vblank_count & 0x1F) <= 0x18) {
            draw_tiles(spr[k], 0x2F, x[side], 0x2D, 0);
            if (k == 1) {
                sprintf(buf, "%d", win[side]);
                draw_big_text(buf, x2[side] + 0x10, 0x2D, 4);
                if (credit_to_start > 1) {
                    if (country != 1) {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x11, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                    } else {
                        sprintf(buf, "%s", "/");
                        draw_big_text(buf, x2[side] + 0x12, 0x2D, 4);
                        sprintf(buf, "%d", credit_to_start);
                        draw_big_text(buf, x2[side] + 0x13, 0x2D, 4);
                    }
                }
            }
        } else {
            erase_tiles(0x14, 2, x[side], 0x2D, 0);
        }
    }
}
