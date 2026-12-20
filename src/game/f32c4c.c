/* FUNC 0x32C4C 0x68 */

extern int D_580BEC;
extern char D_580C6C[];
extern void jtag_scan();

/* The entry load_dbase_ of the debug windows: ends the loading mode. */
void load_dbase(void)
{
    int a[0x54];
    int b[0x54];
    int c[0x54];

    a[0] = 0;
    c[0] = 0xC;
    jtag_scan(b, a, c, D_580BEC + 0x20, 0, 0, 8, 5, D_580C6C);
}
