/* FUNC 0x3B124 0x170 */
/* RODATA 0xA11A4 */
#include "task.h"
#include "window.h"

extern int D_75164;
extern Task *D_8CEFC[][6];
extern TaskSetup D_8CEF0[];
extern char *D_27436C[2];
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

    for (i = 0; i < D_75164; i++) {
        o = D_8CEFC[i][0];
        if (o->flag & 1)
            t = D_27436C[1];
        else
            t = D_27436C[0];
        sprintf(s + 2, D_A1190, D_8CEF0[i].name);
        sprintf(buf, " %s %6X %4X %6X %6X", t, (int)D_8CEF0[i].work, D_8CEF0[i].size, o->stack,
                o->matrix_stack);
        str_pad(s, p->w);
        str_ncopy(s + 0xA, buf, p->w);
        str_pad(s, p->w);
        draw_text(s + 1, text_layer, p->x + 1, p->y + 4 + i, 0, 0);
    }
}
