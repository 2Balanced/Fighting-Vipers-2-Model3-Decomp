/* FUNC 0x3AE48 0x170 */
#include "window.h"

extern unsigned char text_layer[];
extern int value_get_int(char *, int *, unsigned int);
extern void str_fill_spaces(char *, unsigned int);
extern int str_length(const char *);
extern void str_ncopy(char *, char *, int);
extern void str_pad(char *, unsigned int);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* Shows a word as a list of names, one for each bit that is set. */
void window_draw_bits(Window *p, WindowLine *q, char *s)
{
    char **names = q->names;
    unsigned int m = 0x80000000;
    unsigned int m2 = 0x8000;
    unsigned int i = 0;
    int bits = value_get_int(q->data, p->base, q->type);

    for (i = 0; i < 16; i++, m >>= 1, m2 >>= 1) {
        str_fill_spaces(s, 0x43);
        if (m & bits) {
            char *t = names[i];
            unsigned int n = str_length(t);

            if (n < 12)
                n = 12;
            str_ncopy(s + 2, t, n);
        }
        if (m2 & bits) {
            char *t = names[i + 16];
            unsigned int n = str_length(t);

            if (n < 12)
                n = 12;
            str_ncopy(s + 0xF, t, n);
        }
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + p->chosen + 2 + i, 0, 0);
    }
}
