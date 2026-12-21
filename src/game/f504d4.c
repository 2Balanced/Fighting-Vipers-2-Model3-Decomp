/* FUNC 0x504D4 0x48 */
#include "task.h"

extern int task_count;
extern Task *task_works[][6];

/* The entry event_max_init of the debug windows: clears the times of all tasks. */
void event_max_init(void)
{
    int i;
    int zero = 0;
    Task *s;

    for (i = 0; i < task_count; i++) {
        s = task_works[i][0];
        s->longest = zero;
        s->average = zero;
        s->total = zero;
        s->runs = zero;
    }
}
