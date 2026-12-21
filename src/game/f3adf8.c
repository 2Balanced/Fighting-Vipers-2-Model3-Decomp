/* FUNC 0x3ADF8 0x50 */
/* DATA 0x274358 */
#include "window.h"

extern short text_layer[];
extern void draw_text(char *, short *, int, int, int, int);

char D_274358[4] = "\034";

/* Draws the mark in front of the chosen line. */
void window_draw_cursor(Window *o, int *p)
{
    draw_text(D_274358, text_layer, o->x + 1, o->y + o->chosen + 2, p, 0);
}
