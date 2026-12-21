/* FUNC 0x6D604 0x670 */
/* RODATA 0xB2960 */
/* DATA 0x292500 */

/* Test mode: the menu, the input test and the CRT test */

#include "text.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char country_unlocked, test_menu_cursor, sub_mode_request, test_page_cursor;
extern int irq_buttons_pressed;
extern unsigned int irq_buttons;
extern char tiles_crt_colors[], tiles_crt_grid[];
extern short text_layer[];

extern void clear_text_layer(void);
extern void draw_tiles();
extern int billboard_reset(void);
extern void billboard_write(int c);
extern void billboard_lamp_fast(int x);
extern void draw_text(char *, short *, int, int, int, int);

char test_cursor_text[4] = "\034";

/* Lines of the test mode

   The menu with the state each line leads to, the input test and the menu of the output test.
   Places are in characters, column first. */

/* The menu of the test mode: place and text of its lines, and the state each one leads to. */
const MenuLine test_menu_lines[] = {
    {22, 37, "EXIT", -1},
    {22, 6, "CPU MEMORY TEST", 2},
    {22, 8, "VIDEO MEMORY TEST", 4},
    {22, 10, "BOUNDARY SCAN TEST", 6},
    {22, 12, "INPUT TEST", 8},
    {22, 14, "OUTPUT TEST", 10},
    {22, 16, "SOUND TEST", 12},
    {22, 18, "C.R.T. TEST", 14},
    {22, 20, "GAME ASSIGNMENTS", 18},
    {22, 22, "COIN ASSIGNMENTS", 20},
    {22, 24, "BOOKKEEPING", 22},
    {22, 26, "VS DIAGRAM", 24},
    {22, 28, "BACKUP DATA CLEAR", 26},
    {22, 30, "ALL INITIALIZE", 28},
};

/* The input test: place and text of its lines. */
const TextLine input_test_lines[] = {
    {26, 3, "INPUT TEST"},
    {19, 8, "PLAYER       1P      2P"},
    {19, 11, "PUNCH"},
    {19, 13, "KICK"},
    {19, 15, "GUARD"},
    {19, 18, "UP"},
    {19, 20, "DOWN"},
    {19, 22, "LEFT"},
    {19, 24, "RIGHT"},
    {19, 27, "START"},
    {19, 30, "COIN CHUTE #1"},
    {19, 32, "COIN CHUTE #2"},
    {19, 34, "SERVICE"},
    {19, 36, "TEST"},
    {14, 45, "PRESS SERVICE+TEST BUTTON TO EXIT"},
};

/* The input test: where ON or OFF stands for each of the 20 inputs, and its bit. */
const SwitchLine input_test_switches[] = {
    {32, 11, 256},
    {40, 11, 65536},
    {32, 13, 512},
    {40, 13, 0x20000},
    {32, 15, 1024},
    {40, 15, 0x40000},
    {32, 18, 8192},
    {40, 18, 0x200000},
    {32, 20, 4096},
    {40, 20, 0x100000},
    {32, 22, 32768},
    {40, 22, 0x800000},
    {32, 24, 16384},
    {40, 24, 0x400000},
    {32, 27, 16},
    {40, 27, 32},
    {36, 30, 1},
    {36, 32, 2},
    {36, 34, 0x40000008},
    {36, 36, 0x80000004},
};

/* The output test: place and text of its lines. */
const TextLine output_test_lines[] = {
    {25, 24, "EXIT"},
    {25, 16, "1P SIDE CHECK"},
    {25, 18, "2P SIDE CHECK"},
    {25, 20, "CLEAR CHECK"},
};

/* The page TEST MENU; returns the screen chosen. */
int draw_test_menu(void)
{
    int r = 1;
    unsigned char i;

    if (irq_buttons_pressed & 0x40525208) {
        if (test_menu_cursor == 13)
            test_menu_cursor = 0;
        else
            test_menu_cursor++;
    } else if (irq_buttons_pressed & 0xA4A400) {
        if (test_menu_cursor == 0)
            test_menu_cursor = 13;
        else
            test_menu_cursor--;
    } else if (irq_buttons_pressed & 0x80010104)
        r = test_menu_lines[test_menu_cursor].next;
    clear_text_layer();
    draw_text(test_cursor_text, text_layer, 0x14, test_menu_lines[test_menu_cursor].y, 0, 0);
    draw_text("TEST MENU", text_layer, 0x19, 3, 0, 0);
    draw_text("SELECT WITH SERVICE BUTTON", text_layer, 0x12, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", text_layer, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 14; i++)
        draw_text(test_menu_lines[i].text, text_layer, test_menu_lines[i].x, test_menu_lines[i].y, 0, 0);
    return r;
}

/* The page INPUT TEST. */
void draw_input_test(void)
{
    unsigned char i;

    clear_text_layer();
    for (i = 0; i < 15; i++)
        draw_text(input_test_lines[i].text, text_layer, input_test_lines[i].x, input_test_lines[i].y, 0, 0);
}

/* ON or OFF for each input of the page INPUT TEST; service and test together leave it. */
void draw_input_states(void)
{
    unsigned char i;

    for (i = 0; i <= 19; i++) {
        draw_text((irq_buttons & input_test_switches[i].mask) ? "ON " : "OFF", text_layer,
                  input_test_switches[i].x, input_test_switches[i].y, 0,
                  0);
    }
    if ((irq_buttons & 0x40000008) && (irq_buttons & 0x80000004))
        sub_mode_request = 0;
}

/* The page C.R.T. TEST: colours first, then the grid. */
void draw_crt_test(void)
{
    clear_text_layer();
    switch (test_page_cursor) {
    case 0:
        draw_tiles(tiles_crt_colors, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO NEXT", text_layer, 0x12, 0x2d, 0, 0);
        break;
    case 1:
        draw_tiles(tiles_crt_grid, 2, 0, 0, 0);
        draw_text("PRESS TEST BUTTON TO EXIT", text_layer, 0x12, 0x2d, 0, 0);
        break;
    case 2:
    default:
        sub_mode_request = 0;
    }
    if (irq_buttons_pressed & 0x80010104)
        test_page_cursor++;
}

/* The page that tests the billboard. */
void billboard_test(void)
{
    signed char i;
    signed char sel = -1;

    clear_text_layer();
    draw_text("OUTPUT TEST", text_layer, 0x19, 3, 0, 0);
    draw_text(test_cursor_text, text_layer, output_test_lines[0].x - 2, output_test_lines[test_page_cursor].y,
              0, 0);
    draw_text("PRESS SERVICE BUTTON TO SELECT", text_layer, 0x10, 0x2D, 0, 0);
    draw_text("AND PRESS TEST BUTTON", text_layer, 0x14, 0x2E, 0, 0);
    for (i = 0; i < 4; i++)
        draw_text(output_test_lines[i].text, text_layer, output_test_lines[i].x, output_test_lines[i].y, 0,
                  0);
    if (irq_buttons_pressed & 0x40525208) {
        if (test_page_cursor == 3)
            test_page_cursor = 0;
        else
            test_page_cursor++;
    } else if (irq_buttons_pressed & 0xA4A400) {
        if (test_page_cursor == 0)
            test_page_cursor = 3;
        else
            test_page_cursor--;
    }
    if (irq_buttons_pressed & 0x80010104)
        sel = test_page_cursor;
    switch (sel) {
    case 0:
        billboard_reset();
        sub_mode_request = 0;
        break;
    case 1:
        billboard_write(0xF0);
        billboard_lamp_fast(0);
        break;
    case 2:
        billboard_write(0xF9);
        billboard_lamp_fast(1);
        break;
    case 3:
        billboard_reset();
        break;
    }
}
