/* FUNC 0x67B94 0x10 */
#include "task.h"

/* Stops a task. */
void task_stop(Task *task)
{
    task->flag &= ~1;
}
