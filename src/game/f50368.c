/* FUNC 0x50368 0x24 */
/* DATA 0x274A58 */
extern char D_3281EC[];

char *D_274A58 = D_3281EC;
int D_274A5C = 0;

/* The window RECALC_INFO_B1 shows a bone of player 1's weapon. */
void recalc_info_b1_step(void)
{
    D_274A58 = D_3281EC + D_274A5C * 0xA4;
}
