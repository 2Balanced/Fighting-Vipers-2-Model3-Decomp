/* FUNC 0x5EFC8 0x3C */
#include "task.h"

extern int D_581408;
extern void entry_task(void);

/* Starts a player's task if its bit is set in the flags, and returns the flags without it. */
int entry_start_task(int a, Entry *o, int mask)
{
    if (o->flag & 6)
        return a;
    if ((a & mask) == 0)
        return a;
    o->routine = entry_task;
    o->flag = 5;
    D_581408 = 0x524;
    return a & ~mask;
}
