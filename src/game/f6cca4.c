/* FUNC 0x6CCA4 0x2D0 */
/* RODATA 0xB2740 */
/* DATA 0x2924AC */
#include "book.h"
#include "text.h"

extern Settings bookkeep_assignment;
extern unsigned char game_menu_cursor;
extern unsigned char text_layer[];
extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);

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

char *D_2924DC[] = {"JAPANESE", "AMERICAN"};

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
