/* FUNC 0x38FA4 0xEC */
extern unsigned int frame_start;
extern volatile unsigned char SYS_LED;
extern int frame_count;
extern unsigned char switches_unlocked;
extern unsigned char board_switches, board_switches_on, board_switches_off, switches_toggled;
extern unsigned int debug_switches;
extern unsigned int main_mode_mask;
extern unsigned char sub_mode;

extern void F_3B440(void);
extern void read_inputs(void);
extern void update_debug_switches(void);
extern void check_test_button(void);
extern void start_buttons_step(void);
extern void save_regs(void);
extern void main_state_step(void);
extern void restore_regs(void);
extern void pmg_begin_frame(void);
extern void tasks_run(void);
extern void load_colors(void);
extern void windows_step(void);
extern void texture_loader_run(void);
extern void pmg_end_frame(void);

/* One frame: the inputs, the main state, the tasks, the debug windows and the display list. */
void game_frame(void)
{
    unsigned int t;

    asm volatile ("mftb %0" : "=r" (t));
    frame_start = t;
    SYS_LED = -frame_count++;
    F_3B440();
    read_inputs();
    if (switches_unlocked != 1) {
        switches_toggled = 0;
        board_switches_off = 0;
        board_switches_on = 0;
        board_switches = 0;
        debug_switches = 0;
    }
    update_debug_switches();
    check_test_button();
    start_buttons_step();
    if ((main_mode_mask & 0xC00) && sub_mode < 0x20) {
        save_regs();
        main_state_step();
        restore_regs();
    } else {
        pmg_begin_frame();
        save_regs();
        main_state_step();
        restore_regs();
        tasks_run();
        load_colors();
        windows_step();
        texture_loader_run();
        pmg_end_frame();
    }
}
