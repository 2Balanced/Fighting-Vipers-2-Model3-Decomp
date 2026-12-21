/* FUNC 0x3B124 0x170 */
/* RODATA 0xA11A4 */
#include "task.h"
#include "window.h"

extern int task_count;
extern Task *task_works[][6];
extern TaskSetup task_setups[];
extern char *task_enable_names[2];
extern unsigned char text_layer[];
extern char D_A1190[];
extern int sprintf(char *, const char *, ...);
extern void str_pad(char *, unsigned int);
extern void str_ncopy(char *, char *, int);
extern void draw_text(char *, unsigned char *, int, int, int, int);

/* Shows the tasks with their state, work area and stack. */
void window_draw_task_list(Window *p, int a, char *s)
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
        sprintf(s + 2, D_A1190, task_setups[i].name);
        sprintf(buf, " %s %6X %4X %6X %6X", t, (int)task_setups[i].work, task_setups[i].size, o->stack,
                o->matrix_stack);
        str_pad(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 4 + i, 0, 0);
    }
}
