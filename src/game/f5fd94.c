/* FUNC 0x5FD94 0xA4 */
/* RODATA 0xB1640 */
/* DATA 0x27968C */
#include "task.h"

extern int D_7511C, D_75120;
extern unsigned char D_58FDAA, D_58FDB0, D_581892;
extern float D_580D54;

extern void pads_set_repeat(int, int);
extern void task_stop(int);
extern void clear_layers_0_1(void);

extern IntPair D_279688;                /* the second one is D_27968C */

int D_27968C = 0;

/* The choice is over: stops both fighters' tasks and lets the picture fade into white. */
void entry_end(void)
{
    int zero;

    pads_set_repeat(0x18, 1);
    task_stop(D_7511C);
    task_stop(D_75120);
    D_279688.p2 = 0;
    D_279688.p1 = 0;
    zero = 0;
    D_58FDAA = zero;
    clear_layers_0_1();
    D_581892 = 1;
    D_58FDB0 = zero;
    D_580D54 = 0.0f;
}
