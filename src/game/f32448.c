/* FUNC 0x32448 0x200 */
extern int jtag_other_chips;
extern int chip_video[], chip_culling[], jtag_mask_all[];
extern int TILE_REGS[];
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
    jtag_scan(dst, src, one, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_video);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    jtag_reset();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    irq_off();
    src[0] = 0x4000000;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_video);
    TILE_REGS[3] = 0x3000000;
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
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x19, 0, 0, 0xA, 5, chip_culling);
    src[1] = 0;
    src[2] = 0;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x62, 0, 0, 0xB, 5, chip_culling);
    wait_vblank();
    wait_vblank();
}
