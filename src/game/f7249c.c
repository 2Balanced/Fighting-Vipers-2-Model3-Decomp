/* FUNC 0x7249C 0x134 */
extern void (*ending_steps[])(void);
extern unsigned char ending_state, who_plays, smooth_paused, sko_state, stage_no, round_end, sko_cover_frames,
    hide_stage, sko_image_on;
extern int irq_buttons_pressed, vblank_count, ending_part_start;
extern int *replay_ptr, *player0_ptr, *player1_ptr;
extern void task_stop(int *);
extern void set_stage_fog(void), stop_stage_ambience(void), load_stage_record(void);
extern void draw_staff_page(int);

/* Runs the ending; start skips its replays. */
void ending_step(void)
{
    ending_steps[ending_state]();
    if (ending_state <= 4) {
        if ((who_plays == 1 && (irq_buttons_pressed & 0x10)) ||
            (who_plays == 2 && (irq_buttons_pressed & 0x20))) {
            task_stop(replay_ptr);
            task_stop(player0_ptr);
            task_stop(player1_ptr);
            set_stage_fog();
            smooth_paused = 0;
            ending_state = 5;
            sko_state = 0;
            stage_no = 4;
            ending_part_start = vblank_count;
            stop_stage_ambience();
            load_stage_record();
            draw_staff_page(0xA);
            if (round_end == 3) {
                sko_cover_frames = 4;
                hide_stage = 0;
                sko_image_on = 0;
            }
        }
    }
}
