/* FUNC 0x33590 0x10 */
extern int jtag_state;

/* Makes the next jtag_scan begin with a reset of the chips' test ports. */
void jtag_init(void)
{
    jtag_state = -1;
}
