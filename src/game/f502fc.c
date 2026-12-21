/* FUNC 0x502FC 0x24 */
/* DATA 0x274A40 */
#include "skeleton.h"

extern Node player_nodes_1[];

void *recalc_info_0_node = player_nodes_1;
int recalc_info_0_unit = 0;

/* The window RECALC_INFO_0 shows bone recalc_info_0_unit of player 0's
   skeleton. */
void recalc_info_0_step(void)
{
    recalc_info_0_node = player_nodes_1 + recalc_info_0_unit;
}
