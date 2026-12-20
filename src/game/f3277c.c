/* FUNC 0x3277C 0x384 */
extern int D_580BEC, D_580E78, D_11F04C;
extern int D_580BC8[], D_580BD4[], D_580BF8[], D_580C00[], D_580C08[], D_580C1C[], D_580C2C[], D_580C3C[], D_580C6C[];
extern int D_300144[];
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
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C6C);
    src[0] = 0;
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580BF8);
    src[0] = 1;
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C00);
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C2C);
    src[0] = 1;
    if (D_11F04C & 0x200)
        src[0] = 0x40001;
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C1C);
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580BC8);
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580BD4);
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C3C);
    D_580E78 = src[0] = 0x4000008;
    jtag_scan(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C08);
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
