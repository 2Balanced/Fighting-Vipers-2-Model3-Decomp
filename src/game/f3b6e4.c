/* FUNC 0x3B6E4 0x64 */
extern short D_274670, D_274672, D_274674, D_274676;
extern short D_274678, D_27467A, D_27467C, D_27467E;
extern void tilemap_pack_scroll(void);

/* Sets the scroll of all four layers to 0. */
void tilemap_reset_scroll(void)
{
    short zero = 0;

    D_274670 = zero;
    D_274672 = zero;
    D_274674 = zero;
    D_274676 = zero;
    D_274678 = zero;
    D_27467A = zero;
    D_27467C = zero;
    D_27467E = zero;
    tilemap_pack_scroll();
}
