/* FUNC 0x50320 0x24 */
/* DATA 0x274A48 */
extern char player_nodes_2[];

void *recalc_info_1_node = player_nodes_2;
int recalc_info_1_unit = 0;

/* The window RECALC_INFO_1 shows bone recalc_info_1_unit of player 1's
   skeleton. */
void recalc_info_1_step(void)
{
    recalc_info_1_node = recalc_info_1_unit * 164 + player_nodes_2;
}
