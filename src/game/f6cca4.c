/* FUNC 0x6CCA4 0x2D0 */
/* RODATA 0xB2740 */
/* DATA 0x2924AC */
#include "book.h"
#include "text.h"

extern Settings D_120520;
extern unsigned char game_menu_cursor;
extern unsigned char text_layer[];
extern void clear_text_layer(void);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern int sprintf(char *, const char *, ...);

char D_2924AC[4] = "\034";

/* The page GAME ASSIGNMENTS: place and text of its lines. */
const TextLine D_B2740[] = {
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

char *D_2924B0[] = {"OFF", "ON "};

/* The steps of the option DIFFICULTY. */
char *D_2924B8[] = {"VERY EASY", "EASY     ", "NORMAL   ", "HARD     ", "VERY HARD"};

/* The countries of the option COUNTRY. */
char *D_2924CC[] = {"JAPAN ", "U.S.A.", "EXPORT", "ASIA  "};

char *D_2924DC[] = {"JAPANESE", "AMERICAN"};

/* The page GAME ASSIGNMENTS of the test mode. */
void draw_game_assignments(void)
{
    char buf[0x100];
    unsigned char i;

    clear_text_layer();
    draw_text(D_2924AC, text_layer, 0x14, D_B2740[game_menu_cursor + 1].y, 0, 0);
    draw_text("SELECT WITH SERVICE BUTTON", text_layer, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", text_layer, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 16; i++) {
        draw_text(D_B2740[i].text, text_layer, D_B2740[i].x, D_B2740[i].y, 0, 0);
        switch (i) {
        case 1:
            sprintf(buf, "%d", D_120520.matches_1p);
            break;
        case 2:
            sprintf(buf, "%d", D_120520.matches_vs);
            break;
        case 3:
            sprintf(buf, "%d", D_120520.round_time_1p);
            break;
        case 4:
            sprintf(buf, "%d", D_120520.round_time_vs);
            break;
        case 5:
            sprintf(buf, "%s", D_2924B8[D_120520.difficulty]);
            break;
        case 6:
            sprintf(buf, "%d", D_120520.energy_1p);
            break;
        case 7:
            sprintf(buf, "%d", D_120520.energy_vs);
            break;
        case 8:
            sprintf(buf, "%s", D_2924B0[D_120520.advertise_sound]);
            break;
        case 9:
            sprintf(buf, "%s", D_2924B0[D_120520.survival]);
            break;
        case 10:
            sprintf(buf, "%s", D_2924CC[D_120520.country]);
            break;
        case 11:
            sprintf(buf, "%s", D_2924B0[D_120520.vs_finish]);
            break;
        case 12:
            if (D_120520.matches_vs > 2)
                sprintf(buf, "%s", D_2924B0[D_120520.super_ko]);
            else
                sprintf(buf, "-- ");
            break;
        case 13:
            if (D_120520.country == 0)
                sprintf(buf, "%s", D_2924B0[D_120520.bike_logo]);
            else
                sprintf(buf, "-- ");
            break;
        default:
            sprintf(buf, "");
            break;
        }
        draw_text(buf, text_layer, 0x28, D_B2740[i].y, 0, 0);
    }
}
