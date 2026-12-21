/* FUNC 0x728C8 0x90 */
extern unsigned char round_end, sko_state, ending_state;
extern int vblank_count, ending_replay_start, D_274634, D_75128;
extern void (*D_24474[])();
extern void task_stop(int);

/* Ending: shows the replay for 224 frames. */
void ending_show_replay(void)
{
    if (round_end == 3)
        D_24474[sko_state]();
    if (vblank_count - ending_replay_start > 0xdf) {
        task_stop(D_75128);
        D_274634 = 0;
        ending_state++;
    }
}
