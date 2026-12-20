/* FUNC 0x50320 0x24 */
/* DATA 0x274A48 */
extern char D_329E60[];

void *D_274A48 = D_329E60;
int D_274A4C = 0;

/* The window RECALC_INFO_1 shows bone D_274A4C of player 1's skeleton. */
void recalc_info_1_step(void)
{
    D_274A48 = D_274A4C * 164 + D_329E60;
}
