/* FUNC 0x32B68 0x7C */

extern int D_580BEC;
extern char D_580C6C[];
extern void jtag_scan();
extern void wait_vblank(void);

/* Ends the mode for loading models and textures and waits five frames. */
void real3d_loading_off(void)
{
    int a[0x54];
    int b[0x54];
    int c[0x54];

    a[0] = 0;
    c[0] = 0xC;
    jtag_scan(b, a, c, D_580BEC + 0x20, 0, 0, 8, 5, D_580C6C);
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
    wait_vblank();
}
