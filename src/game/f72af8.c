/* FUNC 0x72AF8 0x84 */
extern int vblank_count, ending_part_start, ending_time;
extern unsigned char ending_state, mode_request;
extern int D_7515C;
extern void task_start(int, void (*)());
extern void camera_draw_view();

/* Ending: two seconds later the main mode goes on. */
void ending_finish(void)
{
    if (vblank_count - ending_part_start > 0x7f) {
        task_start(D_7515C, camera_draw_view);
        ending_state = 0;
        ending_time = vblank_count - ending_time;
        mode_request++;
    }
}
