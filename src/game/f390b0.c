/* FUNC 0x390B0 0x78 */
#include "task.h"

extern int task_count;
register Task *cur asm("r12");   /* current object, kept in r12 */
extern Task *entry1_ptr[];
extern TaskSetup task_setups[];

/* Puts the routine, the flag and the number from the task list task_setups into every task's
   record. */
void tasks_init(void)
{
    Task **pp = entry1_ptr;
    TaskSetup *s = task_setups;
    int i, n = task_count;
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
