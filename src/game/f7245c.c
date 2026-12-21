/* FUNC 0x7245C 0x40 */
extern unsigned char ending_state, ending_page, smooth_paused;
extern int layer_priority, vblank_count, ending_time;

/* Sets up the ending. */
void ending_init(void)
{
    ending_state = 0;
    ending_page = 1;
    smooth_paused = 1;
    layer_priority = 0xF00;
    ending_time = vblank_count;
}
