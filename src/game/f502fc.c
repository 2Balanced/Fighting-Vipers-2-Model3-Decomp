/* FUNC 0x502FC 0x24 */
/* DATA 0x274A40 */
#include "skeleton.h"

extern Node D_334EBC[];

void *D_274A40 = D_334EBC;
int D_274A44 = 0;

/* The window RECALC_INFO_0 shows bone D_274A44 of player 0's skeleton. */
void recalc_info_0_step(void)
{
    D_274A40 = D_334EBC + D_274A44;
}
