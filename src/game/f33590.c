/* FUNC 0x33590 0x10 */
extern int D_580CA0;

/* Makes the next jtag_scan begin with a reset of the chips' test ports. */
void jtag_init(void)
{
    D_580CA0 = -1;
}
