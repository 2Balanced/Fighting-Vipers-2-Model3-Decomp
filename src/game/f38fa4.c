/* FUNC 0x38FA4 0xEC */
/* SYM D_FE10001C 0xFE10001C */
extern unsigned int D_274314;
extern volatile unsigned char D_FE10001C;
extern int D_580E28;
extern unsigned char D_110B20;
extern unsigned char D_580F00, D_580F01, D_580F02, D_580F03;
extern unsigned int D_591D14;
extern unsigned int D_58FD4C;
extern unsigned char D_58FD99;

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
    D_274314 = t;
    D_FE10001C = -D_580E28++;
    F_3B440();
    read_inputs();
    if (D_110B20 != 1) {
        D_580F03 = 0;
        D_580F02 = 0;
        D_580F01 = 0;
        D_580F00 = 0;
        D_591D14 = 0;
    }
    update_debug_switches();
    check_test_button();
    start_buttons_step();
    if ((D_58FD4C & 0xC00) && D_58FD99 < 0x20) {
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
