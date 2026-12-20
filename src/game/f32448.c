/* FUNC 0x32448 0x200 */
extern int D_580BEC;
extern int D_580C08[], D_580C6C[], D_300144[];
extern volatile int D_F118000C;
extern void jtag_scan();
extern void wait_vblank(void), jtag_reset(void), irq_off(void), irq_on(void);
extern void wait_ticks();
extern void real3d_config_write(int, int, int);

/* Takes the graphics chips through a reset. */
void real3d_reset(void)
{
    int src[4];
    int dst[2];
    int one[2];

    one[1] = 0;
    one[0] = 1;
    src[1] = 0;
    src[0] = 1;
    jtag_scan(dst, src, one, D_580BEC + 0x20, 0, 0, 8, 5, D_580C08);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    jtag_reset();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    irq_off();
    src[0] = 0x4000000;
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C08);
    D_F118000C = 0x3000000;
    wait_ticks(0xD4347);
    real3d_config_write(4, 2, 0x42);
    real3d_config_write(0x10, 4, 0x80000000);
    wait_ticks(0xD4347);
    real3d_config_write(4, 2, 0x42);
    real3d_config_write(0x10, 4, 0x80000000);
    irq_on();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    src[0] = 0;
    jtag_scan(dst, src, D_300144, D_580BEC + 0x19, 0, 0, 0xA, 5, D_580C6C);
    src[1] = 0;
    src[2] = 0;
    jtag_scan(dst, src, D_300144, D_580BEC + 0x62, 0, 0, 0xB, 5, D_580C6C);
    wait_vblank();
    wait_vblank();
}
