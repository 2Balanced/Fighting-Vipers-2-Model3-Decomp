/* FUNC 0x5051C 0x9C */
#include "task.h"

extern unsigned int debug_switches;
extern int D_75164;
extern Task *D_8CEFC[][6];

/* Works out the longest and the average time of every task that runs. */
void tasks_update_times(void)
{
    int i;
    Task *s;

    if (debug_switches & 0x4000000)
        return;
    for (i = 0; i < D_75164; i++) {
        s = D_8CEFC[i][0];
        if (s->flag & 1) {
            s->runs++;
            if (s->time > s->longest)
                s->longest = s->time;
            s->total += s->time;
            if (s->runs == 0)
                s->average = s->runs;
            else
                s->average = s->total / s->runs;
        }
    }
}
