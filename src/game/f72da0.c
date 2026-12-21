/* FUNC 0x72DA0 0xB0 */
extern unsigned char demo_scene_no, demo_cut_no, demo_state;
extern int heli_info_no, demo_text_next, demo_text_count, demo_text_clock, demo_text_moving;
extern int demo_text_frames, demo_text_no, demo_text_step;
extern short demo_frame;
extern int demo_scene, demo_fighter, demo_next_fighter, heli_info_object;
extern int player0_ptr, player1_ptr, moving_objects;
extern char demo_scenes[];

/* Sets the film of the attract mode back to its start. */
void demo_init(void)
{
    demo_scene_no = 0;
    demo_cut_no = 0;
    heli_info_no = 0;
    demo_text_next = 0;
    demo_text_count = 0;
    demo_text_clock = 0;
    demo_text_moving = 0;
    demo_text_frames = 0;
    demo_text_no = 0;
    demo_text_step = 0;
    demo_frame = 1;
    demo_state = 0;
    demo_scene = (int)demo_scenes;
    demo_fighter = player0_ptr;
    demo_next_fighter = player1_ptr;
    heli_info_object = moving_objects;
}
