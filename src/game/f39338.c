/* FUNC 0x39338 0x118 */
/* RODATA 0xA1170 */
#include "window.h"

extern Window *windows[];
extern unsigned int window_count;
extern int windows_visible;
extern char *main_mode_name, *sub_mode_name;
extern char window_title[];
extern int sprintf(char *, const char *, ...);
extern int windows_count_open(void);
extern void window_draw_front(Window *), window_draw_back(void *);

/* Draws the open windows, the lowest first. */
void windows_draw(void)
{
    unsigned int n = window_count;
    unsigned int i, j, k;
    Window *o;

    if (windows_visible != 0) {
        sprintf(window_title, "%s.%s", main_mode_name, sub_mode_name);
        k = windows_count_open();
        for (i = 1; i <= k; i++) {
            for (j = 0; j < n; j++) {
                o = windows[j];
                if (o->order == i) {
                    if (o->state == 2)
                        window_draw_front(o);
                    else
                        window_draw_back(o);
                    if (o->drawn != 0)
                        o->drawn(o);
                    break;
                }
            }
        }
    }
}
