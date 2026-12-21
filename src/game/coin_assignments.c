/* FUNC 0x6DC74 0xC44 */
/* RODATA 0xB2D88 */
/* DATA 0x292504 */

/* Test mode: COIN ASSIGNMENTS */

#include "text.h"
#include "book.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

typedef struct {
    char to_start, to_continue;
} Credits;

extern unsigned char D_580D79, bonus_adder, D_580D7F, sub_mode_request, coin_manual_page, coin_setting_no;
extern unsigned char credit_to_continue, credit_to_start;
extern int buttons_pressed;
extern signed char bonus_adder_man, chute1_coin_rate_man, chute2_coin_rate_man, chute_type;
extern signed char coin_credit_pair, coin_menu_cursor, coin_to_credit_man;
extern char bookkeep_assignment[];
extern short text_layer[];

extern void clear_text_layer(void);
extern void save_bookkeep_assignment(void);
extern int sound_queue(int);
extern void draw_text(char *, short *, int, int, int, int);
extern int sprintf(char *, const char *, ...);

void draw_coin_settings(void);
void change_chute_type(int a, unsigned char *b);
void change_coin_setting(signed char a, signed char *p);
void change_credits_to_start(signed char a, signed char *p);
void change_manual_value(signed char a, signed char *p);
void close_coin_settings(void);
void close_manual_setting(void);
void open_manual_setting(void);

/* Writes a text at (a, b) for the memory tests. The text arrives in r5 and goes to sprintf untouched. */
void test_print(unsigned char a, unsigned char b)
{
    char buf[256];

    sprintf(buf, "%s");
    draw_text(buf, text_layer, a, b, 0, 0);
}

/* Writes the checksum a and the text b at (c + 8, d). */
void test_print_sum(unsigned short a, char *b, unsigned char c, unsigned char d)
{
    char buf[256];

    sprintf(buf, " %04x%s", a, b);
    draw_text(buf, text_layer, c + 8, d, 0, 0);
}

/* the cursor */
char coin_cursor_text[] = "\x1C";

/* headings */
static const TextLine top[3] = {
    {0x17, 0x3, "COIN ASSIGNMENTS"},
    {0x13, 0x24, "SELECT WITH SERVICE BUTTON"},
    {0x13, 0x26, "  AND PRESS TEST BUTTON"},
};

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

/* Takes the coin settings out of the saved options. */
void coin_settings_load(void)
{
    coin_menu_cursor = 4;
    chute_type = bookkeep_assignment[4];
    coin_credit_pair = bookkeep_assignment[9];
    credit_to_start = bookkeep_assignment[5];
    credit_to_continue = bookkeep_assignment[7];
    coin_manual_page = bookkeep_assignment[0xA];
    coin_setting_no = bookkeep_assignment[0xB];
    D_580D79 = bookkeep_assignment[0xD];
    D_580D7F = bookkeep_assignment[0xE];
    bonus_adder = bookkeep_assignment[0xF];
    coin_to_credit_man = bookkeep_assignment[0x10];
    chute1_coin_rate_man = bookkeep_assignment[0x11];
    chute2_coin_rate_man = bookkeep_assignment[0x12];
    bonus_adder_man = bookkeep_assignment[0x13];
}

/* Puts the coin settings back into the saved options and leaves the page. */
void coin_settings_save(void)
{
    sub_mode_request = 0;
    (*(Settings *)&bookkeep_assignment).chute_type = chute_type;
    (*(Settings *)&bookkeep_assignment).credit_pair = coin_credit_pair;
    (*(Settings *)&bookkeep_assignment).credit_to_start = credit_to_start;
    (*(Settings *)&bookkeep_assignment).credit_to_continue = credit_to_continue;
    (*(Settings *)&bookkeep_assignment).manual_page = coin_manual_page;
    (*(Settings *)&bookkeep_assignment).setting_no = coin_setting_no;
    (*(Settings *)&bookkeep_assignment).bD = D_580D79;
    (*(Settings *)&bookkeep_assignment).bE = D_580D7F;
    (*(Settings *)&bookkeep_assignment).bonus_adder = bonus_adder;
    (*(Settings *)&bookkeep_assignment).coin_to_credit_man = coin_to_credit_man;
    (*(Settings *)&bookkeep_assignment).chute1_coin_rate_man = chute1_coin_rate_man;
    (*(Settings *)&bookkeep_assignment).chute2_coin_rate_man = chute2_coin_rate_man;
    (*(Settings *)&bookkeep_assignment).bonus_adder_man = bonus_adder_man;
    save_bookkeep_assignment();
}

/* The page COIN ASSIGNMENTS: the cursor, and what the buttons change. */
void coin_settings_input(void)
{
    int r = 0;
    int n;
    int w;

    if (coin_manual_page == 0) {
        n = 5;
        n--;
    } else {
        n = 5;
        n--;
    }
    w = buttons_pressed;
    if (w & 0x202000) {
        if (--coin_menu_cursor < 0)
            coin_menu_cursor = n;
        if (coin_menu_cursor == 3 && coin_manual_page == 1 && chute_type == 1)
            coin_menu_cursor--;
    } else if (w & 0x80101008) {
        if (++coin_menu_cursor > n)
            coin_menu_cursor = 0;
        if (coin_menu_cursor == 3 && coin_manual_page == 1 && chute_type == 1)
            coin_menu_cursor++;
    } else if (w & 0x40424204) {
        r = 1;
    } else if (w & 0x818100) {
        r = -1;
    }
    if (r != 0) {
        if (coin_manual_page == 0)
            coin_page_routines[coin_menu_cursor](r, coin_page_values[coin_menu_cursor]);
        else
            manual_page_routines[coin_menu_cursor](r, manual_page_values[coin_menu_cursor]);
    }
    draw_coin_settings();
}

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

/* COIN CHUTE TYPE: common or individual. The coin setting goes back to 1, if it isn't 0. */
void change_chute_type(int a, unsigned char *b)
{
    *b ^= 1;
    if (coin_setting_no)
        coin_setting_no = 1;
}

/* CREDIT TO START and CREDIT TO CONTINUE go together: one of eleven pairs. The second byte of a
   pair is read as base + i*2 then offset 1 (add, lbz 1(r9)); writing tbl[i * 2 + 1] folds the 1
   into the base address instead. */
void change_credits_to_start(signed char a, signed char *p)
{
    *p += a;
    if (*p < 0)
        *p = 10;
    else if (*p > 10)
        *p = 0;
    credit_to_start = ((Credits *)&credit_pairs)[*p].to_start;
    credit_to_continue = ((Credits *)&credit_pairs)[*p].to_continue;
}

/* COIN/CREDIT SETTING: 1 to 27, with individual chutes to 15. The limit is an if statement: the
   compiler turns it into masks, and its jump on !chute_type is what makes the != 0 mask go
   through abs (extsb, srawi, xor, subf); a ?: gives the == 0 mask (addic, subfe) instead. */
void change_coin_setting(signed char a, signed char *p)
{
    int lim;

    if (!chute_type)
        lim = 27;
    else
        lim = 15;
    *p += a;
    if (*p <= 0)
        *p = lim;
    else if (*p > lim)
        *p = 1;
}

/* MANUAL SETTING: opens the second page. */
void open_manual_setting(void)
{
    coin_manual_page = 1;
    coin_menu_cursor = 4;
}

/* EXIT: leaves the page COIN ASSIGNMENTS. */
void close_coin_settings(void)
{
    coin_settings_save();
}

/* MANUAL SETTING: a value of the second page, 1 to 9. */
void change_manual_value(signed char a, signed char *p)
{
    coin_setting_no = 0;
    *p += a;
    if (*p <= 0)
        *p = 9;
    else if (*p > 9)
        *p = 1;
}

/* EXIT of the second page: back to the first one. */
void close_manual_setting(void)
{
    coin_manual_page = 0;
    coin_menu_cursor = 3;
}

/* The sound of a coin. */
int play_coin_sound(void)
{
    return sound_queue(0xA02E23);
}
