/* FUNC 0x3A4DC 0x3FC */
/* RODATA 0xA1130 */
/* DATA 0x27431C */
#include "window.h"

extern int sprintf(char *, const char *, ...);
extern int str_length(const char *);
extern void str_ncopy(char *, char *, int);
extern int value_get_int(char *, int *, unsigned int),
    value_get_bit(char *, int *, unsigned int, unsigned int);
extern float value_get_float(char *, int *, unsigned int);

/* The formats of numbers, by the way a line shows its value (shown). */
char *window_value_formats[] = {
    "%13.4f", "%13.8f", "%8d", "%8d", "%8x", "%08x", "%8X", "%08X", "", "", "", "", "",
};

char *window_bit_names[] = {"OFF", "ON "};

/* Puts a line's name and value into the text p. */
void window_draw_line(WindowLine *it, int no, char *p, int w, int q, int len)
{
    char buf[0x50];
    char *d, *s, *fmt, *t;
    char **names;
    int n;

    d = p + len + 3;
    str_ncopy(p + 2, it->name, len);
    fmt = window_value_formats[it->shown];
    switch (it->shown) {
    case 0:
    case 1:
        sprintf(buf, fmt, value_get_float(it->data, (int *)q, it->type));
        str_ncopy(d - 5, buf, str_length(buf));
        break;
    case 2:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
        sprintf(buf, fmt, value_get_int(it->data, (int *)q, it->type));
        str_ncopy(d, buf, str_length(buf));
        break;
    case 8:
    case 9:
    case 10:
        if (it->type <= 0xF)
            s = it->data;
        else if (it->type <= 0x1F)
            s = it->data + q;
        else
            s = it->data + *(int *)q;
        if (it->shown == 8) {
            n = 0x40 - len;
        } else if (it->shown == 10) {
            n = 0x40 - len;
            d = p + 2;
        } else {
            n = str_length(s);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
        }
        str_ncopy(d, s, n);
        break;
    case 11:
    case 12:
    case 13:
        if (it->type <= 0xF)
            s = *(char **)it->data;
        else if (it->type <= 0x1F)
            s = *(char **)(it->data + q);
        else
            s = *(char **)(it->data + *(int *)q);
        if (it->shown == 11) {
            n = 0x40 - len;
        } else if (it->shown == 13) {
            n = 0x40 - len;
            d = p + 2;
        } else {
            n = str_length(s);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
        }
        str_ncopy(d, s, n);
        break;
    case 14:
        str_ncopy(d, window_bit_names[value_get_bit(it->data, (int *)q, it->type, it->bound)], 3);
        break;
    case 15:
        switch (it->mode) {
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
        case 8:
            break;
        case 1:
            n = value_get_int(it->data, (int *)q, it->type);
            names = it->names;
            str_ncopy(d, names[n], 0x40 - len);
            break;
        case 9:
            n = value_get_int(it->data, (int *)q, it->type);
            names = it->names;
            t = names[n];
            n = str_length(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            str_ncopy(d, t, n);
            break;
        case 2:
            n = value_get_int(it->data, (int *)q, it->type);
            names = *(char ***)it->names;
            str_ncopy(d, names[n], 0x40 - len);
            break;
        case 10:
            n = value_get_int(it->data, (int *)q, it->type);
            names = *(char ***)it->names;
            t = names[n];
            n = str_length(t);
            d = p;
            if (w - n + 1 > 0)
                d += w - n + 1;
            str_ncopy(d, t, n);
            break;
        }
        break;
    case 16:
        break;
    }
}
