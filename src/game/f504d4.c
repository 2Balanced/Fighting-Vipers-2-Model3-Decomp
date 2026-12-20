/* FUNC 0x504D4 0x48 */
#include "task.h"

extern int D_75164;
extern Task *D_8CEFC[][6];

/* The entry event_max_init of the debug windows: clears the times of all tasks. */
void event_max_init(void)
{
    int i;
    int zero = 0;
    Task *s;

    for (i = 0; i < D_75164; i++) {
        s = D_8CEFC[i][0];
        s->longest = zero;
        s->average = zero;
        s->total = zero;
        s->runs = zero;
    }
}
