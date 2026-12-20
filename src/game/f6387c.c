/* FUNC 0x6387C 0x20 */
extern void cpu_end_mode(void);

/* Mode 0 (no_act). */
void cpu_mode_none(void)
{
    cpu_end_mode();
}
