/* FUNC 0x3277C 0x384 */
extern int jtag_other_chips, video_mode_bits, config_flags;
extern int chip_texture_01[], chip_texture_10[], chip_polygon[], chip_pixel_0[], chip_video[],
    chip_texture_00[], chip_pixel_1[], chip_texture_11[], chip_culling[];
extern int jtag_mask_all[];
extern void jtag_scan();
extern void wait_vblank(void);
extern void real3d_config_write(int, int, int);
extern int F_334DC(int, int, int, int);
extern void real3d_flush(int);
extern int database_load_nodes(int), database_load_tables(int);
extern void real3d_loading_on(void), F_32CB4(void);

/* Switches the graphics chips on one after the other and loads the models at x. */
void real3d_start(int x)
{
    int src[82];
    int dst[82];

    wait_vblank();
    real3d_config_write(4, 2, 0x42);
    real3d_config_write(0x10, 4, 0x80000000);
    wait_vblank();
    src[0] = 0xC;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_culling);
    src[0] = 0;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_polygon);
    src[0] = 1;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_pixel_0);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_pixel_1);
    src[0] = 1;
    if (config_flags & 0x200)
        src[0] = 0x40001;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_00);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_01);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_10);
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_texture_11);
    video_mode_bits = src[0] = 0x4000008;
    jtag_scan(dst, src, jtag_mask_all, jtag_other_chips + 0x20, 0, 0, 8, 5, chip_video);
    wait_vblank();
    wait_vblank();
    F_334DC(2, 0x7FFC, 4, 0x20000);
    wait_vblank();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    database_load_nodes(x);
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    database_load_tables(x);
    real3d_flush(2);
    wait_vblank();
    database_load_tables(x);
    real3d_flush(2);
    wait_vblank();
    real3d_loading_on();
    F_32CB4();
    real3d_flush(2);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
}
