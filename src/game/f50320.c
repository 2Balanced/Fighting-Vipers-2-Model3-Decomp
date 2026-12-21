/* FUNC 0x50320 0x24 */
/* DATA 0x274A48 */
extern char player_nodes_2[];

void *D_274A48 = player_nodes_2;
int D_274A4C = 0;

/* The window RECALC_INFO_1 shows bone D_274A4C of player 1's skeleton. */
void recalc_info_1_step(void)
{
    D_274A48 = D_274A4C * 164 + player_nodes_2;
}
