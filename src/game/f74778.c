/* FUNC 0x74778 0x34 */
extern int billboard_clear_wins(int);
extern int billboard_lamp_off(int);
extern int billboard_write(int);

/* Clears everything on the billboard. */
int billboard_reset(void)
{
    billboard_clear_wins(2);
    billboard_lamp_off(2);
    return billboard_write(0x8f);
}
