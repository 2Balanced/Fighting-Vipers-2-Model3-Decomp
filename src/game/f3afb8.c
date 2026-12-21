/* FUNC 0x3AFB8 0x16C */
/* RODATA 0xA1190 */
#include "task.h"
#include "window.h"

extern int task_count;
extern Task *task_works[][6];
extern TaskSetup task_setups[];
extern char *task_enable_names[2];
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

    for (i = 0; i < task_count; i++) {
        o = task_works[i][0];
        if (o->flag & 1)
            t = task_enable_names[1];
        else
            t = task_enable_names[0];
        sprintf(s + 2, "%s", task_setups[i].name);
        sprintf(buf, " %s %5d%5d%5d", t, o->time, o->average, o->longest);
        str_pad(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 4 + i, 0, 0);
    }
}
