/* FUNC 0x6E0E8 0x604 */
/* RODATA 0xB2D94 */
/* DATA 0x292504 */
#include "text.h"

extern unsigned char text_layer[];
extern signed char coin_setting_no, bonus_adder_man, coin_manual_page, chute_type, chute2_coin_rate_man,
    coin_credit_pair, chute1_coin_rate_man, coin_menu_cursor, coin_to_credit_man;
extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void change_chute_type(int, int), change_credits_to_start(int, int), change_coin_setting(int, int),
    open_manual_setting(int, int), close_coin_settings(int, int);
extern void change_manual_value(int, int), close_manual_setting(int, int);

/* headings */
static const TextLine top[3] = {
    {0x17, 0x3, "COIN ASSIGNMENTS"},
    {0x13, 0x24, "SELECT WITH SERVICE BUTTON"},
    {0x13, 0x26, "  AND PRESS TEST BUTTON"},
};
/* the cursor */
char coin_cursor_text[] = "\x1C";
/* the coin setting's page */
TextLine coin_page_lines[8] = {
    {0x11, 0x6, "COIN CHUTE TYPE"},
    {0x11, 0x8, "CREDIT TO START      CREDIT"},
    {0x11, 0xA, "CREDIT TO CONTINUE   CREDIT"},
    {0x11, 0xC, "COIN/CREDIT SETTING #"},
    {0x11, 0x10, "COIN CHUTE #1"},
    {0x11, 0x16, "COIN CHUTE #2"},
    {0x11, 0x1C, "MANUAL SETTING"},
    {0x11, 0x1E, "EXIT"},
};
/* the manual setting's page */
TextLine manual_page_lines[5] = {
    {0x11, 0x8, "COIN TO CREDIT"},
    {0x11, 0xC, "BONUS ADDER"},
    {0x11, 0x10, "COIN CHUTE #1 MULTIPLIER"},
    {0x11, 0x16, "COIN CHUTE #2 MULTIPLIER"},
    {0x11, 0x1E, "EXIT"},
};
/* what a press changes, and the value it changes, per line of each page */
void (*coin_page_routines[5])(int, int) = {change_chute_type, change_credits_to_start, change_coin_setting,
    open_manual_setting, close_coin_settings};
signed char *coin_page_values[5] = {&chute_type, &coin_credit_pair, &coin_setting_no, &coin_manual_page, 0};
void (*manual_page_routines[5])(int, int) = {change_manual_value, change_manual_value, change_manual_value,
    change_manual_value, close_manual_setting};
signed char *manual_page_values[5] = {&coin_to_credit_man, &bonus_adder_man, &chute1_coin_rate_man,
    &chute2_coin_rate_man, 0};
static const TextLine chute[2] = {
    {0x23, 0x6, "  COMMON  "},
    {0x23, 0x6, "INDIVIDUAL"},
};
/* credits to start and to continue */
const signed char credit_pairs[11][2] = {{1, 1}, {2, 1}, {3, 1}, {3, 2}, {4, 1}, {4, 2}, {4, 3}, {5, 1},
    {5, 2}, {5, 3}, {5, 4}};
static const signed char pageY[5] = {6, 8, 0xC, 0x1C, 0x1E};
static const signed char manualY[5] = {8, 0xC, 0x10, 0x16, 0x1E};
char *coin_setting_texts[21] = {
    "1 COIN  1 CREDIT ",
    "1 COIN  2 CREDITS",
    "1 COIN  3 CREDITS",
    "1 COIN  4 CREDITS",
    "1 COIN  5 CREDITS",
    "1 COIN  6 CREDITS",
    "2 COINS 1 CREDIT ",
    "2 COINS 2 CREDITS",
    "2 COINS 3 CREDITS",
    "3 COINS 1 CREDIT ",
    "3 COINS 3 CREDITS",
    "4 COINS 1 CREDIT ",
    "4 COINS 2 CREDITS",
    "4 COINS 5 CREDITS",
    "5 COINS 1 CREDIT ",
    "5 COINS 3 CREDITS",
    "5 COINS 6 CREDITS",
    "4 COINS 4 CREDITS",
    "FREE PLAY        ",
    "5 COINS 2 CREDITS",
    "MANUAL SET       ",
};
/* per coin setting and chute: number of lines, then the lines
   (coin_setting_texts) */
signed char coin_setting_lines[28][2][6] = {
    {{1, 20, -1, -1, -1, -1}, {1, 20, -1, -1, -1, -1}},
    {{1, 0, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 3, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 4, -1, -1, -1, -1}, {1, 0, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {1, 1, -1, -1, -1, -1}},
    {{1, 4, -1, -1, -1, -1}, {1, 1, -1, -1, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {1, 2, -1, -1, -1, -1}},
    {{1, 3, -1, -1, -1, -1}, {1, 3, -1, -1, -1, -1}},
    {{1, 4, -1, -1, -1, -1}, {1, 4, -1, -1, -1, -1}},
    {{1, 5, -1, -1, -1, -1}, {1, 5, -1, -1, -1, -1}},
    {{1, 6, -1, -1, -1, -1}, {1, 6, -1, -1, -1, -1}},
    {{1, 0, -1, -1, -1, -1}, {1, 6, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {1, 6, -1, -1, -1, -1}},
    {{2, 0, 8, -1, -1, -1}, {2, 0, 8, -1, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {2, 0, 8, -1, -1, -1}},
    {{1, 9, -1, -1, -1, -1}, {1, 9, -1, -1, -1, -1}},
    {{1, 11, -1, -1, -1, -1}, {1, 11, -1, -1, -1, -1}},
    {{4, 0, 7, 10, 13, -1}, {4, 0, 7, 10, 13, -1}},
    {{1, 4, -1, -1, -1, -1}, {4, 0, 7, 10, 13, -1}},
    {{1, 14, -1, -1, -1, -1}, {1, 14, -1, -1, -1, -1}},
    {{1, 1, -1, -1, -1, -1}, {2, 9, 19, -1, -1, -1}},
    {{3, 6, 12, 15, -1, -1}, {3, 6, 12, 15, -1, -1}},
    {{1, 2, -1, -1, -1, -1}, {3, 6, 12, 15, -1, -1}},
    {{5, 1, 7, 10, 17, 16}, {5, 1, 7, 10, 17, 16}},
    {{1, 5, -1, -1, -1, -1}, {5, 0, 7, 10, 17, 16}},
    {{1, 18, -1, -1, -1, -1}, {1, 18, -1, -1, -1, -1}},
};
signed char coin_setting_rows[2] = {0x10, 0x16};
/* the settings there are when the chutes are INDIVIDUAL: both count like the first one */
const signed char individual_settings[16] = {0, 1, 2, 3, 4, 5, 0xB, 0xC, 0xF, 0x11, 0x12, 0x13, 0x15, 0x17,
    0x19, 0x1B};
char *coin_to_credit_texts[10] = {
    "1 COIN  1 CREDIT",
    "1 COIN  1 CREDIT",
    "2 COINS 1 CREDIT",
    "3 COINS 1 CREDIT",
    "4 COINS 1 CREDIT",
    "5 COINS 1 CREDIT",
    "6 COINS 1 CREDIT",
    "7 COINS 1 CREDIT",
    "8 COINS 1 CREDIT",
    "9 COINS 1 CREDIT",
};
char *bonus_adder_texts[10] = {
    "NO BONUS ADDER",
    "NO BONUS ADDER",
    "2 COINS GIVE 1 EXTRA COINS",
    "3 COINS GIVE 1 EXTRA COINS",
    "4 COINS GIVE 1 EXTRA COINS",
    "5 COINS GIVE 1 EXTRA COINS",
    "6 COINS GIVE 1 EXTRA COINS",
    "7 COINS GIVE 1 EXTRA COINS",
    "8 COINS GIVE 1 EXTRA COINS",
    "9 COINS GIVE 1 EXTRA COINS",
};
char *coin_rate_texts[10] = {
    "1 COIN COUNTS AS 1 COIN ",
    "1 COIN COUNTS AS 1 COIN ",
    "1 COIN COUNTS AS 2 COINS",
    "1 COIN COUNTS AS 3 COINS",
    "1 COIN COUNTS AS 4 COINS",
    "1 COIN COUNTS AS 5 COINS",
    "1 COIN COUNTS AS 6 COINS",
    "1 COIN COUNTS AS 7 COINS",
    "1 COIN COUNTS AS 8 COINS",
    "1 COIN COUNTS AS 9 COINS",
};

/* Draws the page COIN ASSIGNMENTS or its second page, MANUAL SETTING. */
void draw_coin_settings(void)
{
    char a[4], b[4];
    unsigned char i;

    clear_text_layer();
    for (i = 0; i < 3; i++)
        draw_text(top[i].text, text_layer, top[i].x, top[i].y, 0, 0);
    if (coin_manual_page == 0) {
        draw_text(coin_cursor_text, text_layer, 0xF, pageY[coin_menu_cursor], 0, 0);
        for (i = 0; i < 8; i++)
            draw_text(coin_page_lines[i].text, text_layer, coin_page_lines[i].x, coin_page_lines[i].y, 0, 0);
        for (i = 0; i < 5; i++) {
            signed char k, j, n, m, *p;

            switch (i) {
            case 0:
                draw_text(chute[chute_type].text, text_layer, chute[chute_type].x, chute[chute_type].y, 0, 0);
                break;
            case 1:
                sprintf(a, "%d", credit_pairs[coin_credit_pair][0]);
                sprintf(b, "%d", credit_pairs[coin_credit_pair][1]);
                draw_text(a, text_layer, 0x24, 8, 0, 0);
                draw_text(b, text_layer, 0x24, 0xA, 0, 0);
                break;
            case 2:
                k = coin_setting_no;
                if (chute_type == 1) {
                    k = individual_settings[k];
                    draw_text("  ", text_layer, 0x1C, 0x10, 0, 0);
                    draw_text("             ", text_layer, 0x11, 0x16, 0, 0);
                }
                if (k == 0) {
                    draw_text("  ", text_layer, 0x25, 0xC, 0, 0);
                } else {
                    sprintf(a, "%d", k);
                    draw_text(a, text_layer, 0x26, 0xC, 0, 0);
                }
                for (j = 0; j <= (signed char)(chute_type ^ 1); j++) {
                    p = coin_setting_lines[k][j];
                    n = *p++;
                    m = 0;
                    while ((unsigned int)n-- > 0) {
                        draw_text(coin_setting_texts[*p], text_layer, 0x20, coin_setting_rows[j] + m, 0, 0);
                        p++;
                        m++;
                    }
                }
                break;
            }
        }
    } else {
        draw_text("MANUAL SETTING", text_layer, 0x18, 5, 0, 0);
        draw_text(coin_cursor_text, text_layer, 0xF, manualY[coin_menu_cursor], 0, 0);
        for (i = 0; i < 5; i++) {
            draw_text(manual_page_lines[i].text, text_layer, manual_page_lines[i].x, manual_page_lines[i].y,
                      0, 0);
            switch (i) {
            case 0:
                draw_text(coin_to_credit_texts[coin_to_credit_man], text_layer, 0x20, 8, 0, 0);
                break;
            case 1:
                draw_text(bonus_adder_texts[bonus_adder_man], text_layer, 0x20, 0xC, 0, 0);
                break;
            case 2:
                draw_text(coin_rate_texts[chute1_coin_rate_man], text_layer, 0x15, 0x12, 0, 0);
                break;
            case 3:
                if (chute_type == 0)
                    draw_text(coin_rate_texts[chute2_coin_rate_man], text_layer, 0x15, 0x18, 0, 0);
                break;
            }
        }
        if (chute_type == 1) {
            draw_text("                        ", text_layer, 0x11, 0x16, 0, 0);
            draw_text("  ", text_layer, 0x1C, 0x10, 0, 0);
        }
    }
}
