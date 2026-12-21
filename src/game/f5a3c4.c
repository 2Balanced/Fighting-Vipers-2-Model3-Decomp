/* FUNC 0x5A3C4 0x694 */
/* RODATA 0xB0FD8 */
/* DATA 0x27963E */
#include "book.h"

extern Bookkeeping bookkeep;
extern int vblank_count, mode_timer;
extern unsigned char who_plays, chute_type;
extern signed char coin_setting_no, credit_to_continue;
extern const unsigned char individual_settings[];
extern void draw_picture(int, int, int, int);
extern void draw_big_text(char *, short, short, short);
extern int sprintf(char *, const char *, ...);

unsigned char continue_blink = 0;

/* CONTINUE ?, the seconds left, and the credits on the side of the one who lost. */
void draw_continue(void)
{
    unsigned short num[10] = { 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x3A, 0x3B, 0x3C };
    unsigned short x[2] = { 2, 0x2A };
    char buf[4];
    unsigned char win[2] = { bookkeep.left[0], bookkeep.left[1] };
    int n;
    unsigned short t;

    if (!(vblank_count & 0x3F))
        continue_blink = continue_blink == 0;
    switch (who_plays) {
    case 1:
        n = 0;
        break;
    case 2:
        n = 1;
        break;
    default:
        return;
    }
    t = (unsigned short)mode_timer >> 6;
    draw_picture(0x3D, 0x11, 0x21, 0);
    draw_picture(num[t], 0x1D, 0x27, 0);
    if (chute_type == 0) {
        if (coin_setting_no == 0x1B) {
            if (continue_blink == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else
                draw_big_text("FREE PLAY              ", x[n], 0x2D, 4);
        } else if (bookkeep.left[0] == 0) {
            if (continue_blink == 0)
                draw_big_text("INSERT COIN(S)         ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", bookkeep.left[0]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (credit_to_continue > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", credit_to_continue);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        } else if (bookkeep.left[0] < credit_to_continue) {
            if (continue_blink == 0)
                draw_big_text("INSERT MORE COIN(S)    ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", bookkeep.left[0]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                draw_big_text("/", x[n] + 9, 0x2D, 4);
                sprintf(buf, "%1d", credit_to_continue);
                draw_big_text(buf, x[n] + 10, 0x2D, 4);
            }
        } else {
            if (continue_blink == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%d", bookkeep.left[0]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (credit_to_continue > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", credit_to_continue);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        }
    } else {
        if (individual_settings[coin_setting_no] == 0x1B) {
            if (continue_blink == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else
                draw_big_text("FREE PLAY              ", x[n], 0x2D, 4);
        } else if (win[n] == 0) {
            if (continue_blink == 0)
                draw_big_text("INSERT COIN(S)         ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", win[n]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (credit_to_continue > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", credit_to_continue);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        } else if (win[n] < credit_to_continue) {
            if (continue_blink == 0)
                draw_big_text("INSERT MORE COIN(S)    ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%1d", win[n]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                draw_big_text("/", x[n] + 9, 0x2D, 4);
                sprintf(buf, "%1d", credit_to_continue);
                draw_big_text(buf, x[n] + 10, 0x2D, 4);
            }
        } else {
            if (continue_blink == 0)
                draw_big_text("PRESS START BUTTON     ", x[n], 0x2D, 4);
            else {
                draw_big_text("CREDITS                ", x[n], 0x2D, 4);
                sprintf(buf, "%d", win[n]);
                draw_big_text(buf, x[n] + 8, 0x2D, 4);
                if (credit_to_continue > 1) {
                    draw_big_text("/", x[n] + 9, 0x2D, 4);
                    sprintf(buf, "%1d", credit_to_continue);
                    draw_big_text(buf, x[n] + 10, 0x2D, 4);
                }
            }
        }
    }
}
