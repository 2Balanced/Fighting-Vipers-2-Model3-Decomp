/* FUNC 0x50344 0x24 */
/* DATA 0x274A50 */
#include "skeleton.h"

extern Node weapon_nodes_1[];

Node *recalc_info_b0_node = weapon_nodes_1;
int recalc_info_b0_unit = 0;

/* The window RECALC_INFO_B0 shows a bone of player 0's weapon. */
void recalc_info_b0_step(void)
{
    recalc_info_b0_node = weapon_nodes_1 + recalc_info_b0_unit;
}
