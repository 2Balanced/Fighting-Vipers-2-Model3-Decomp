/* FUNC 0x71D3C 0xA0 */
extern unsigned int D_591D14;
extern unsigned char D_58145F;
extern unsigned int D_58FD4C;
extern unsigned int D_58FD50;
extern int D_581408;
extern void start_button_continue(void);
extern void start_button_begin(void);
extern void start_button_join(void);

/* May somebody start now? Goes by the main mode. */
void start_buttons_step(void)
{
    unsigned int flags;

    if ((D_591D14 & 0x24000000) || D_58145F)
        return;
    flags = D_58FD4C;
    if (!(flags & 0x3FC00000))
        return;
    if ((flags & 0x3000000) && (D_58FD50 & 0x78000))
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
        if (D_581408 > 0)
            start_button_begin();
        return;
    }
    start_button_join();
}
