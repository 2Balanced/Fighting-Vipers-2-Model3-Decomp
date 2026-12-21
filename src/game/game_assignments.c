/* FUNC 0x6CCA4 0x960 */
/* RODATA 0xB2740 */
/* DATA 0x2924AC */

/* Test mode: GAME ASSIGNMENTS */

#include "book.h"
#include "text.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char game_menu_cursor, text_layer[], country_unlocked, super_ko_option, country_code_count;
extern unsigned char sub_mode_request, country, match_point_vs;
extern int debug_switches, buttons_pressed;
extern signed char match_point_1p, game_time_1p, game_time_vs, difficulty;
extern short energy_1p, energy_vs;
extern char test_cursor_text[];
extern Settings bookkeep_assignment;

extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);
extern void save_bookkeep_assignment(void);

void change_match_count_vs(signed char);
void change_round_time_1p(signed char);
void change_round_time_vs(signed char);
void change_difficulty(signed char);
void change_energy_1p(signed char);
void change_energy_vs(signed char);
void toggle_advertise_sound(void);
void toggle_survival_mode(void);
void country_code_step(void);
void toggle_vs_finish(void);
void toggle_super_ko(void);
void toggle_bike_logo(void);
void game_assignments_default(void);
void game_assignments_exit(void);
signed char change_country(signed char x);
signed char change_match_count_1p(signed char d);

char game_cursor_text[4] = "\034";

/* The page GAME ASSIGNMENTS: place and text of its lines. */
const TextLine game_menu_lines[] = {
    {25, 3, "GAME ASSIGNMENTS"},
    {22, 8, "MATCH COUNT(1P)"},
    {22, 9, "MATCH COUNT(VS)"},
    {22, 11, "ROUND TIME(1P)"},
    {22, 12, "ROUND TIME(VS)"},
    {22, 14, "DIFFICULTY"},
    {22, 16, "ENERGY MAX(1P)"},
    {22, 17, "ENERGY MAX(VS)"},
    {22, 19, "ADVERTISE SOUND"},
    {22, 21, "SURVIVAL MODE"},
    {22, 23, "COUNTRY"},
    {22, 25, "VS FINISH"},
    {22, 27, "SUPER K.O."},
    {22, 29, "BIKE LOGO"},
    {22, 34, "INITIALIZE"},
    {22, 36, "EXIT"},
};

char *off_on_texts[] = {"OFF", "ON "};

/* The steps of the option DIFFICULTY. */
char *difficulty_texts[] = {"VERY EASY", "EASY     ", "NORMAL   ", "HARD     ", "VERY HARD"};

/* The countries of the option COUNTRY. */
char *country_texts[] = {"JAPAN ", "U.S.A.", "EXPORT", "ASIA  "};

char *japanese_american_texts[] = {"JAPANESE", "AMERICAN"};

/* The page GAME ASSIGNMENTS of the test mode. */
void draw_game_assignments(void)
{
    char buf[0x100];
    unsigned char i;

    clear_text_layer();
    draw_text(game_cursor_text, text_layer, 0x14, game_menu_lines[game_menu_cursor + 1].y, 0, 0);
    draw_text("SELECT WITH SERVICE BUTTON", text_layer, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", text_layer, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 16; i++) {
        draw_text(game_menu_lines[i].text, text_layer, game_menu_lines[i].x, game_menu_lines[i].y, 0, 0);
        switch (i) {
        case 1:
            sprintf(buf, "%d", bookkeep_assignment.matches_1p);
            break;
        case 2:
            sprintf(buf, "%d", bookkeep_assignment.matches_vs);
            break;
        case 3:
            sprintf(buf, "%d", bookkeep_assignment.round_time_1p);
            break;
        case 4:
            sprintf(buf, "%d", bookkeep_assignment.round_time_vs);
            break;
        case 5:
            sprintf(buf, "%s", difficulty_texts[bookkeep_assignment.difficulty]);
            break;
        case 6:
            sprintf(buf, "%d", bookkeep_assignment.energy_1p);
            break;
        case 7:
            sprintf(buf, "%d", bookkeep_assignment.energy_vs);
            break;
        case 8:
            sprintf(buf, "%s", off_on_texts[bookkeep_assignment.advertise_sound]);
            break;
        case 9:
            sprintf(buf, "%s", off_on_texts[bookkeep_assignment.survival]);
            break;
        case 10:
            sprintf(buf, "%s", country_texts[bookkeep_assignment.country]);
            break;
        case 11:
            sprintf(buf, "%s", off_on_texts[bookkeep_assignment.vs_finish]);
            break;
        case 12:
            if (bookkeep_assignment.matches_vs > 2)
                sprintf(buf, "%s", off_on_texts[bookkeep_assignment.super_ko]);
            else
                sprintf(buf, "-- ");
            break;
        case 13:
            if (bookkeep_assignment.country == 0)
                sprintf(buf, "%s", off_on_texts[bookkeep_assignment.bike_logo]);
            else
                sprintf(buf, "-- ");
            break;
        default:
            sprintf(buf, "");
            break;
        }
        draw_text(buf, text_layer, 0x28, game_menu_lines[i].y, 0, 0);
    }
}

/* Changes the option under the cursor. */
void game_assignment_change(signed char dir)
{
    switch (game_menu_cursor) {
    case 0:
        change_match_count_1p(dir);
        break;
    case 1:
        change_match_count_vs(dir);
        break;
    case 2:
        change_round_time_1p(dir);
        break;
    case 3:
        change_round_time_vs(dir);
        break;
    case 4:
        change_difficulty(dir);
        break;
    case 5:
        change_energy_1p(dir);
        break;
    case 6:
        change_energy_vs(dir);
        break;
    case 7:
        toggle_advertise_sound();
        break;
    case 8:
        toggle_survival_mode();
        break;
    case 9:
        if (country_unlocked != 0 || (debug_switches & 0x400000))
            change_country(dir);
        else
            country_code_step();
        break;
    case 10:
        toggle_vs_finish();
        break;
    case 11:
        if (match_point_vs > 2)
            toggle_super_ko();
        break;
    case 12:
        if (country == 0)
            toggle_bike_logo();
        break;
    case 13:
        game_assignments_default();
        break;
    case 14:
        game_assignments_exit();
        break;
    }
}

/* MATCH COUNT(1P): 2 to 5 rounds. */
signed char change_match_count_1p(signed char d)
{
    signed char v = match_point_1p;

    if (d) {
        v++;
        if (v >= 6)
            v = 2;
    } else {
        v--;
        if (v <= 1)
            v = 5;
    }
    match_point_1p = v;
    return d;
}

/* MATCH COUNT(VS): 2 to 5 rounds. No super K.O. with two. */
void change_match_count_vs(signed char dir)
{
    signed char v = match_point_vs;

    if (dir != 0) {
        v++;
        if (v >= 6)
            v = 2;
    } else {
        v--;
        if (v <= 1)
            v = 5;
    }
    if (v == 2)
        super_ko_option = 0;
    match_point_vs = v;
}

/* ROUND TIME(1P): 20 to 60 seconds in steps of five, up if c is set. The wraps compile to masks on
   the compare's LT bit (v < 61 keeps v) and GT bit (v > 19 keeps v). */
void change_round_time_1p(signed char c)
{
    signed char v = game_time_1p;

    if (c) {
        v += 5;
        if (v > 60)
            v = 20;
    } else {
        v -= 5;
        if (v < 20)
            v = 60;
    }
    game_time_1p = v;
}

/* ROUND TIME(VS): 20 to 60 seconds in steps of five. */
void change_round_time_vs(signed char dir)
{
    signed char v = game_time_vs;

    if (dir) {
        v += 5;
        if (v >= 61)
            v = 20;
    } else {
        v -= 5;
        if (v <= 19)
            v = 60;
    }
    game_time_vs = v;
}

/* DIFFICULTY: one of five, the next one or the one before. */
void change_difficulty(signed char a)
{
    signed char v = difficulty;

    if (a != 0) {
        v++;
        if (v >= 5)
            v = 0;
    } else {
        v--;
        if (v < 0)
            v = 4;
    }
    difficulty = v;
}

/* The energy of the fighters in play against the computer: 160 to 360. */
void change_energy_1p(signed char d)
{
    short v = energy_1p;

    if (d) {
        v += 10;
        if (v >= 0x169)
            v = 0xA0;
    } else {
        v -= 10;
        if (v <= 0x9F)
            v = 0x168;
    }
    energy_1p = v;
}

/* The energy for play between two: 180 to 400 in steps of ten, up if a is set. Each wrap is turned
   into masks: mfcr takes the compare's LT bit (rlwinm 5, so v < 401 keeps v) or GT bit (rlwinm 6,
   so v > 179 keeps v). */
void change_energy_vs(signed char a)
{
    short v = energy_vs;

    if (a) {
        v += 10;
        if (v > 400)
            v = 180;
    } else {
        v -= 10;
        if (v < 180)
            v = 400;
    }
    energy_vs = v;
}

/* ADVERTISE SOUND: whether the attract mode plays sounds. */
void toggle_advertise_sound(void)
{
    bookkeep_assignment.advertise_sound ^= 1;
}

/* SURVIVAL MODE: on or off. */
void toggle_survival_mode(void)
{
    bookkeep_assignment.survival ^= 1;
}

/* The option at 0x31, which is on no page. Nothing calls it. */
void toggle_option_31(void)
{
    bookkeep_assignment.b31 ^= 1;
}

/* The option at 0x32, which is on no page. Nothing calls it. */
void toggle_option_32(void)
{
    bookkeep_assignment.b32 ^= 1;
}

/* COUNTRY: one of four, the next one or the one before. */
signed char change_country(signed char x)
{
    signed char v = country;

    if (x != 0) {
        v++;
        if (v >= 4)
            v = 0;
    } else {
        v--;
        if (v < 0)
            v = 3;
    }
    country = v;
    return x;
}

/* The option VS FINISH: a match between two players ends the game for both, instead of the winner
   going on. */
void toggle_vs_finish(void)
{
    bookkeep_assignment.vs_finish ^= 1;
}

/* SUPER K.O.: on or off. */
void toggle_super_ko(void)
{
    bookkeep_assignment.super_ko ^= 1;
}

/* The option at 0x39, which is on no page. Nothing calls it. */
void toggle_option_39(void)
{
    bookkeep_assignment.b39 ^= 1;
}

/* The maker's name on the bicycle: on or off. */
void toggle_bike_logo(void)
{
    bookkeep_assignment.bike_logo ^= 1;
}

/* The options as they are at the factory. */
void game_assignments_default(void)
{
    int two = 2;
    int one = 1;

    bookkeep_assignment.matches_1p = two;
    bookkeep_assignment.matches_vs = 3;
    bookkeep_assignment.round_time_1p = 0x1e;
    bookkeep_assignment.round_time_vs = 0x2d;
    bookkeep_assignment.difficulty = two;
    bookkeep_assignment.energy_1p = 0xd2;
    bookkeep_assignment.energy_vs = 0xd2;
    bookkeep_assignment.advertise_sound = one;
    bookkeep_assignment.survival = 0;
    bookkeep_assignment.b31 = one;
    bookkeep_assignment.b32 = 0;
    bookkeep_assignment.vs_finish = 0;
    bookkeep_assignment.super_ko = one;
    bookkeep_assignment.b39 = 0;
    bookkeep_assignment.bike_logo = one;
}

/* Saves the options and leaves the page. */
void game_assignments_exit(void)
{
    unsigned char zero = 0;

    country_code_count = zero;
    country_unlocked = zero;
    save_bookkeep_assignment();
    sub_mode_request = zero;
}

/* The buttons of the hidden line, one after another: left or start of player 1 three times, right
   or start twice, left or start. */
int country_code[] = {32784, 32784, 32784, 16400, 16400, 32784};

/* A hidden line of the game assignments

   Six buttons in the right order (country_code) set country_unlocked, and line 9 of the
   page can be changed. Behind it the sign for the cursor of the test mode. */

unsigned char country_unlocked = 0;

/* The buttons that unlock the option COUNTRY, one after another. */
void country_code_step(void)
{
    if (buttons_pressed & country_code[country_code_count])
        country_code_count++;
    else
        country_code_count = 0;
    if (country_code_count == 6)
        country_unlocked = 1;
}
