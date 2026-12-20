/* FUNC 0x326AC 0xD0 */
/* RODATA 0x92D34 */
extern int D_300000[81], D_300144[81], D_300288[81];
extern int D_798000;
extern int *D_580C38;
extern unsigned char D_580C18;
extern short D_30EDCC[];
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
        D_300144[i] = -1;
        D_300288[i] = 0;
        D_300000[i] = 0;
    }
    D_580C38 = &D_798000;
    jtag_init();
    jtag_find_chips();
    if (D_580C18 == 1)
        draw_text("ONE PROCESSOR DETECTED", D_30EDCC, 4, 3, 0, 0);
    else if (D_580C18 == 2)
        draw_text("TWO PROCESSORS DETECTED", D_30EDCC, 4, 3, 0, 0);
    else
        draw_text("INVALID CONFIG DETECTED", D_30EDCC, 4, 3, 0, 0);
    real3d_reset();
    gamma_load_default();
    jtag_check_chips();
}
