/* FUNC 0x3277C 0x384 */
extern int D_580BEC, D_580E78, D_11F04C;
extern int D_580BC8[], D_580BD4[], D_580BF8[], D_580C00[], D_580C08[], D_580C1C[], D_580C2C[], D_580C3C[], D_580C6C[];
extern int D_300144[];
extern void F_335A0();
extern void wait_vblank(void);
extern void real3d_config_write(int, int, int);
extern int F_334DC(int, int, int, int);
extern void F_33518(int);
extern int F_330AC(int), F_33088(int);
extern void F_32B00(void), F_32CB4(void);

void F_3277C(int x)
{
    int src[82];
    int dst[82];

    wait_vblank();
    real3d_config_write(4, 2, 0x42);
    real3d_config_write(0x10, 4, 0x80000000);
    wait_vblank();
    src[0] = 0xC;
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C6C);
    src[0] = 0;
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580BF8);
    src[0] = 1;
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C00);
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C2C);
    src[0] = 1;
    if (D_11F04C & 0x200)
        src[0] = 0x40001;
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C1C);
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580BC8);
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580BD4);
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C3C);
    D_580E78 = src[0] = 0x4000008;
    F_335A0(dst, src, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, D_580C08);
    wait_vblank();
    wait_vblank();
    F_334DC(2, 0x7FFC, 4, 0x20000);
    wait_vblank();
    F_33518(2);
    wait_vblank();
    wait_vblank();
    F_33518(2);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    F_33518(2);
    wait_vblank();
    wait_vblank();
    F_330AC(x);
    F_33518(2);
    wait_vblank();
    wait_vblank();
    F_33088(x);
    F_33518(2);
    wait_vblank();
    F_33088(x);
    F_33518(2);
    wait_vblank();
    F_32B00();
    F_32CB4();
    F_33518(2);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
}
