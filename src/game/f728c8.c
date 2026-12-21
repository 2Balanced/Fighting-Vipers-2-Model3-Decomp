/* FUNC 0x728C8 0x90 */
extern unsigned char round_end, sko_state, ending_state;
extern int vblank_count, ending_replay_start, tile_colors_requested, replay_ptr;
extern void (*sko_steps[])();
extern void task_stop(int);

/* Ending: shows the replay for 224 frames. */
void ending_show_replay(void)
{
    if (round_end == 3)
        sko_steps[sko_state]();
    if (vblank_count - ending_replay_start > 0xdf) {
        task_stop(replay_ptr);
        tile_colors_requested = 0;
        ending_state++;
    }
}
