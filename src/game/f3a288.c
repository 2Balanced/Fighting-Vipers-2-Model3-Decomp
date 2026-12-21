/* FUNC 0x3A288 0x254 */
/* RODATA 0xA1180 */
/* DATA 0x2743A4 */
#include "window.h"

extern Window *windows[];
extern char prj29p_fv2_03_27_00_59_text[];
extern unsigned char text_layer[];
extern int sprintf(char *, const char *, ...);
extern void str_fill_spaces(char *p, unsigned int n);
extern void str_pad(char *, unsigned int);
extern char *str_put_at_space(char *dst, char *src, unsigned int n);
extern void str_ncopy(char *, char *, int);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern void window_draw_task_times(Window *, WindowLine *, char *),
    window_draw_task_list(Window *, WindowLine *, char *), window_draw_bits(Window *, WindowLine *, char *);
extern void window_draw_line(WindowLine *, int, char *, int, int, int);

unsigned int window_line_no = 0;

/* Draws the title and the lines of a window. */
void window_draw(Window *p, int attr)
{
    char s[0x80], buf[0x80];
    Window *q;
    WindowLine *it, *items;
    unsigned int i, k, n;

    if (p->lines_of != 0)
        q = windows[p->lines_of];
    else
        q = p;
    str_fill_spaces(s, 0x43);
    if (p->no == 0) {
        str_ncopy(s + 1, prj29p_fv2_03_27_00_59_text, p->w);
    } else {
        sprintf(buf, " (%d,%d)", p->x, p->y);
        str_ncopy(s + 1, p->title, 0x40);
        str_put_at_space(s + 1, buf, 0x40);
    }
    str_pad(s, p->w);
    draw_text(s + 1, text_layer, p->x + 1, p->y + 1, attr, 0);
    k = p->top;
    n = q->count;
    for (i = 0; i < p->h; i++, k++) {
        if (k < n) {
            items = q->lines;
            it = &items[k];
        }
        if (it->mode == 4) {
            if (it->type == 0) {
                window_draw_task_times(p, it, s);
                return;
            }
            window_draw_task_list(p, it, s);
            return;
        }
        if (it->mode == 3) {
            window_draw_bits(p, it, s);
            return;
        }
        str_fill_spaces(s, 0x43);
        if (k < n) {
            items = q->lines;
            window_line_no = k;
            it = &items[k];
            window_draw_line(it, i, s, p->w, (int)p->base, p->column);
        }
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 2 + i, attr, 0);
    }
}
