/* FUNC 0x5E52C 0x70 */
/* DATA 0x279650 */
extern unsigned char D_279652;
extern int tile_colors_requested, mode_timer;

unsigned char ending_colors_state = 0;
unsigned char ending_colors_step = 0;

/* Has the colours of the ending loaded before it starts. */
void wait_ending_colors(void)
{
    if (ending_colors_state == 0) {
        tile_colors_requested = 1;
        ending_colors_state++;
    }
    if (ending_colors_state == 1 && ending_colors_step > 10) {
        tile_colors_requested = 0;
        ending_colors_state = 0;
        ending_colors_step = 0;
        D_279652 = 0xF;
        mode_timer = 0;
    }
}
