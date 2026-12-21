/* FUNC 0x39128 0xEC */
#include "task.h"

register Task *cur asm("r12");
register char *sp asm("r1");
extern int task_count;
extern Task *entry1_ptr[];
extern int running_task_no;
extern Task *running_task;
extern int mtx_stack_top;
extern unsigned int game_flags;
extern unsigned int frame_count;

extern void stopwatch3_start(void);
extern void stopwatch3_read(void *);
extern void mtx_push(void);
extern void tasks_update_times(void);

/* Runs the tasks one after the other and measures their times. If the copyright text was wrong
   (security_start_check), it also pushes a matrix that nothing takes off again, during half of the
   time: the copy protection. */
void tasks_run(void)
{
    int i, n;
    Task **pp;
    int s;

    n = task_count;
    pp = entry1_ptr;
    for (i = 0; i < n; i++, pp++) {
        stopwatch3_start();
        cur = *pp;
        asm ("mr %0,1" : "=r" (s));    /* the stack pointer, kept by the task */
        cur->stack = s;
        running_task = cur;
        running_task_no = i;
        cur->matrix_stack = mtx_stack_top;
        if (cur->flag & 1)
            cur->routine();
        stopwatch3_read(((char *)&cur->time));
    }
    if ((game_flags & 1) && (frame_count & 0x800))
        mtx_push();
    tasks_update_times();
}
