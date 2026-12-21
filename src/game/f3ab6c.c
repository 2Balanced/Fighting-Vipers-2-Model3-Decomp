/* FUNC 0x3AB6C 0x15C */
#include "window.h"

extern unsigned char text_layer[];
extern void window_frame_line(unsigned char *, unsigned int, int, unsigned char *);
extern void draw_text(unsigned char *, unsigned char *, int, int, int, int);

/* Draws the frame of a window from the six characters s. */
void window_draw_frame(Window *p, int a, unsigned char *s)
{
    unsigned char buf[0x80];
    int x, y;

    window_frame_line(buf, p->w, 0, s);
    x = p->x;
    y = p->y;
    draw_text(buf, text_layer, x, y, a, 0);
    window_frame_line(buf, p->w, 1, s);
    draw_text(buf, text_layer, x, y + (p->h + 2), a, 0);
    buf[0] = s[1];
    buf[1] = 0;
    x = p->x;
    for (y = p->y + 1; y < p->y + p->h + 2; y++) {
        draw_text(buf, text_layer, x, y, a, 0);
        draw_text(buf, text_layer, x + p->w + 1, y, a, 0);
    }
}
