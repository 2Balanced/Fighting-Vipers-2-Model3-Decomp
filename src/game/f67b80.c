/* FUNC 0x67B80 0x14 */
#include "task.h"

/* Starts a task with this routine. */
void task_start(Task *task, void (*routine)(void))
{
    task->flag |= 1;
    task->routine = routine;
}
