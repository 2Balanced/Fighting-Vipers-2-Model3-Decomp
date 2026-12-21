/* FUNC 0x3AFB8 0x16C */
/* RODATA 0xA1190 */
#include "task.h"
#include "window.h"

extern int D_75164;
extern Task *D_8CEFC[][6];
extern TaskSetup D_8CEF0[];
extern char *D_27436C[2];
extern unsigned char text_layer[];
extern int sprintf(char *, const char *, ...);
extern void str_pad(char *, unsigned int);
extern void str_ncopy(char *, char *, int);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* Shows the tasks with their state and their times. */
void window_draw_task_times(Window *p, int a, char *s)
{
    char buf[0x80];
    int i;
    Task *o;
    char *t;

    for (i = 0; i < D_75164; i++) {
        o = D_8CEFC[i][0];
        if (o->flag & 1)
            t = D_27436C[1];
        else
            t = D_27436C[0];
        sprintf(s + 2, "%s", D_8CEF0[i].name);
        sprintf(buf, " %s %5d%5d%5d", t, o->time, o->average, o->longest);
        str_pad(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 4 + i, 0, 0);
    }
}
