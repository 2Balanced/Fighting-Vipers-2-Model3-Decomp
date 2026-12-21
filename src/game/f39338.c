/* FUNC 0x39338 0x118 */
/* RODATA 0xA1170 */
#include "window.h"

extern Window *D_79F58[];
extern unsigned int D_11F020;
extern int D_27437C;
extern char *D_2742F0, *D_2742F4;
extern char window_title[];
extern int sprintf(char *, const char *, ...);
extern int windows_count_open(void);
extern void window_draw_front(Window *), window_draw_back(void *);

/* Draws the open windows, the lowest first. */
void windows_draw(void)
{
    unsigned int n = D_11F020;
    unsigned int i, j, k;
    Window *o;

    if (D_27437C != 0) {
        sprintf(window_title, "%s.%s", D_2742F0, D_2742F4);
        k = windows_count_open();
        for (i = 1; i <= k; i++) {
            for (j = 0; j < n; j++) {
                o = D_79F58[j];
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
