/* FUNC 0x326AC 0xD0 */
/* RODATA 0x92D34 */
extern int jtag_mask_none[81], jtag_mask_all[81], jtag_zeros[81];
extern int dma_buffer;
extern int *scan_errors;
extern unsigned char real3d_processors;
extern short text_layer[];
extern void jtag_init(void);
extern void jtag_find_chips(void);
extern void real3d_reset(void);
extern void gamma_load_default(void);
extern void jtag_check_chips(void);
extern void draw_text(char *, short *, int, int, int, int);

/* Finds the graphics chips, shows how many processors the board has and resets them. */
void real3d_init(void)
{
    int i;

    for (i = 0; i <= 80; i++) {
        jtag_mask_all[i] = -1;
        jtag_zeros[i] = 0;
        jtag_mask_none[i] = 0;
    }
    scan_errors = &dma_buffer;
    jtag_init();
    jtag_find_chips();
    if (real3d_processors == 1)
        draw_text("ONE PROCESSOR DETECTED", text_layer, 4, 3, 0, 0);
    else if (real3d_processors == 2)
        draw_text("TWO PROCESSORS DETECTED", text_layer, 4, 3, 0, 0);
    else
        draw_text("INVALID CONFIG DETECTED", text_layer, 4, 3, 0, 0);
    real3d_reset();
    gamma_load_default();
    jtag_check_chips();
}
