/* FUNC 0x39128 0xEC */
#include "task.h"

register Task *cur asm("r12");
register char *sp asm("r1");
extern int D_75164;
extern Task *D_75108[];
extern int D_58FDBC;
extern Task *D_58FDC0;
extern int D_58FDC4;
extern unsigned int D_5813F0;
extern unsigned int D_580E28;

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

    n = D_75164;
    pp = D_75108;
    for (i = 0; i < n; i++, pp++) {
        stopwatch3_start();
        cur = *pp;
        asm ("mr %0,1" : "=r" (s));    /* the stack pointer, kept by the task */
        cur->stack = s;
        D_58FDC0 = cur;
        D_58FDBC = i;
        cur->matrix_stack = D_58FDC4;
        if (cur->flag & 1)
            cur->routine();
        stopwatch3_read(((char *)&cur->time));
    }
    if ((D_5813F0 & 1) && (D_580E28 & 0x800))
        mtx_push();
    tasks_update_times();
}
