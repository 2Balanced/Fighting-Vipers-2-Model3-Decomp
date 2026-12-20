/* FUNC 0x390B0 0x78 */
#include "task.h"

extern int D_75164;
register Task *cur asm("r12");   /* current object, kept in r12 */
extern Task *D_75108[];
extern TaskSetup D_8CEF0[];

/* Puts the routine, the flag and the number from the task list D_8CEF0 into every task's record. */
void tasks_init(void)
{
    Task **pp = D_75108;
    TaskSetup *s = D_8CEF0;
    int i, n = D_75164;
    int zero = 0;

    for (i = 0; i < n; i++, s++, pp++) {
        cur = *pp;
        cur->flag = s->flag;
        cur->routine = (int)s->routine;
        cur->no = s->no;
        cur->time = zero;
        cur->longest = zero;
        cur->average = zero;
        cur->total = zero;
        cur->runs = zero;
    }
}
