/* FUNC 0x71D3C 0xA0 */
extern unsigned int debug_switches;
extern unsigned char survival_mode;
extern unsigned int main_mode_mask;
extern unsigned int sub_mode_mask;
extern int entry_timer;
extern void start_button_continue(void);
extern void start_button_begin(void);
extern void start_button_join(void);

/* May somebody start now? Goes by the main mode. */
void start_buttons_step(void)
{
    unsigned int flags;

    if ((debug_switches & 0x24000000) || survival_mode)
        return;
    flags = main_mode_mask;
    if (!(flags & 0x3FC00000))
        return;
    if ((flags & 0x3000000) && (sub_mode_mask & 0x78000))
        return;
    if (flags & 0xC00000) {
        start_button_continue();
        return;
    }
    if (flags & 0x30000000) {
        start_button_begin();
        return;
    }
    if (flags & 0xC000000) {
        if (entry_timer > 0)
            start_button_begin();
        return;
    }
    start_button_join();
}
