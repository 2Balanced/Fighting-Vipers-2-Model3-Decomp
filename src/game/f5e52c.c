/* FUNC 0x5E52C 0x70 */
/* DATA 0x279650 */
extern unsigned char D_279652;
extern int D_274634, mode_timer;

unsigned char D_279650 = 0;
unsigned char D_279651 = 0;

/* Has the colours of the ending loaded before it starts. */
void wait_ending_colors(void)
{
    if (D_279650 == 0) {
        D_274634 = 1;
        D_279650++;
    }
    if (D_279650 == 1 && D_279651 > 10) {
        D_274634 = 0;
        D_279650 = 0;
        D_279651 = 0;
        D_279652 = 0xF;
        mode_timer = 0;
    }
}
