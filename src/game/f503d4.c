/* FUNC 0x503D4 0x24 */
/* DATA 0x274A70 */

extern int D_274F80[][3];

int D_274A70 = 0;
int (*D_274A74)[3] = D_274F80;

/* The window MIRROR_INFO3 shows a pair of bones that exchange their places. */
void mirror_info3_step(void)
{
    D_274A74 = D_274F80 + D_274A70;
}
