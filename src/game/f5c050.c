/* FUNC 0x5C050 0x644 */
#include "book.h"

extern Bookkeeping bookkeep;
extern unsigned char chute_type;
extern signed char coin_setting_no, credit_to_start;
extern int vblank_count;
extern const unsigned char individual_settings[];
extern void draw_picture(int, int, int, int);
extern void erase_picture(int, int, int, int);
extern void draw_coins(void);

#define CREDITS(p, x) { \
    Bookkeeping *b = &bookkeep; \
    if (b->left[p] < 10) { \
        draw_picture(b->left[p] + 0x62, x, 0x2D, 0); \
        if (credit_to_start > 1) { \
            draw_picture(0x6C, x + 2, 0x2D, 0); \
            draw_picture(credit_to_start + 0x62, x + 4, 0x2D, 0); \
        } \
    } else { \
        hi = b->left[p] / 10; \
        draw_picture(hi + 0x62, x, 0x2D, 0); \
        lo = b->left[p] % 10; \
        draw_picture(lo + 0x62, x + 2, 0x2D, 0); \
        if (credit_to_start > 1) { \
            draw_picture(0x6C, x + 4, 0x2D, 0); \
            draw_picture(credit_to_start + 0x62, x + 6, 0x2D, 0); \
        } \
    } \
}

/* Credits and INSERT COIN(S) or PRESS START BUTTON during the attract mode. */
void draw_adv_credits(void)
{
    signed char hi, lo;
    if (chute_type == 0) {
        if (coin_setting_no == 0x1B) {
            if ((vblank_count & 0x1F) <= 0x18)
                draw_picture(0x73, 0x12, 0x2A, 0);
            else
                erase_picture(0x73, 0x12, 0x2A, 0);
            draw_picture(0x70, 2, 0x2D, 0);
        } else {
            if (bookkeep.left[0] == 0) {
                if ((vblank_count & 0x1F) <= 0x18)
                    draw_picture(0x71, 0x16, 0x2A, 0);
                else
                    erase_picture(0x73, 0x12, 0x2A, 0);
            } else if (bookkeep.left[0] < credit_to_start) {
            if ((vblank_count & 0x1F) <= 0x18)
                draw_picture(0x72, 0x12, 0x2A, 0);
            else
                erase_picture(0x73, 0x12, 0x2A, 0);
            } else {
            if ((vblank_count & 0x1F) <= 0x18)
                draw_picture(0x73, 0x12, 0x2A, 0);
            else
                erase_picture(0x73, 0x12, 0x2A, 0);
            }
            draw_picture(0x6F, 1, 0x2D, 0);
            CREDITS(0, 0xF)
        }
    } else {
        if (individual_settings[coin_setting_no] == 0x1B) {
            if ((vblank_count & 0x1F) <= 0x18) {
                draw_picture(0x73, 2, 0x2A, 0);
                draw_picture(0x73, 0x22, 0x2A, 0);
            } else {
                erase_picture(0x73, 2, 0x2A, 0);
                erase_picture(0x73, 0x22, 0x2A, 0);
            }
            draw_picture(0x70, 2, 0x2D, 0);
            draw_picture(0x70, 0x2E, 0x2D, 0);
        } else {
            if (bookkeep.left[0] == 0) {
                if ((vblank_count & 0x1F) <= 0x18)
                    draw_picture(0x71, 2, 0x2A, 0);
                else
                    erase_picture(0x73, 2, 0x2A, 0);
            } else if (bookkeep.left[0] < credit_to_start) {
            if ((vblank_count & 0x1F) <= 0x18)
                draw_picture(0x72, 2, 0x2A, 0);
            else
                erase_picture(0x73, 2, 0x2A, 0);
            } else {
            if ((vblank_count & 0x1F) <= 0x18)
                draw_picture(0x73, 2, 0x2A, 0);
            else
                erase_picture(0x73, 2, 0x2A, 0);
            }
            draw_picture(0x6F, 1, 0x2D, 0);
            CREDITS(0, 0xF)
            if (bookkeep.left[1] == 0) {
                if ((vblank_count & 0x1F) <= 0x18)
                    draw_picture(0x71, 0x2A, 0x2A, 0);
                else
                    erase_picture(0x73, 0x22, 0x2A, 0);
            } else if (bookkeep.left[1] < credit_to_start) {
            if ((vblank_count & 0x1F) <= 0x18)
                draw_picture(0x72, 0x23, 0x2A, 0);
            else
                erase_picture(0x73, 0x22, 0x2A, 0);
            } else {
            if ((vblank_count & 0x1F) <= 0x18)
                draw_picture(0x73, 0x22, 0x2A, 0);
            else
                erase_picture(0x73, 0x22, 0x2A, 0);
            }
            draw_picture(0x6F, 0x28, 0x2D, 0);
            CREDITS(1, 0x36)
        }
    }
    draw_coins();
}
