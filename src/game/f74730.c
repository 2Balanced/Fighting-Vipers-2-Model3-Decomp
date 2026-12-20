/* FUNC 0x74730 0x20 */
extern int billboard_reset(void);

/* Clears the billboard when the program starts. */
int billboard_init(void)
{
    return billboard_reset();
}
