/* FUNC 0x50368 0x24 */
/* DATA 0x274A58 */
extern char weapon_nodes_2[];

char *recalc_info_b1_node = weapon_nodes_2;
int recalc_info_b1_unit = 0;

/* The window RECALC_INFO_B1 shows a bone of player 1's weapon. */
void recalc_info_b1_step(void)
{
    recalc_info_b1_node = weapon_nodes_2 + recalc_info_b1_unit * 0xA4;
}
