/* FUNC 0x60D34 0x84 */
/* RODATA 0xB1750 */
#include "task.h"

extern BytePair D_279668, D_27966C, D_279670, D_279674, D_27967C;
extern float D_279680[2];

/* The cursors at the ends of the row, the first costumes. */
void entry_reset(void)
{
    D_27967C.p1 = 0;
    D_27966C.p1 = 0;
    D_279668.p1 = 0;
    D_27967C.p2 = 10;
    D_27966C.p2 = 10;
    D_279668.p2 = 10;
    D_279674.p2 = 0;
    D_279670.p2 = 0;
    D_279674.p1 = 0;
    D_279670.p1 = 0;
    D_279680[0] = -4.0f;
    D_279680[1] = 4.0f;
}
