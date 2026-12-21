/* FUNC 0x3ADF8 0x50 */
/* DATA 0x274358 */
#include "window.h"

extern short text_layer[];
extern void draw_text(char *, short *, int, int, int, int);

char window_cursor_text[4] = "\034";

/* Draws the mark in front of the chosen line. */
void window_draw_cursor(Window *o, int *p)
{
    draw_text(window_cursor_text, text_layer, o->x + 1, o->y + o->chosen + 2, p, 0);
}
