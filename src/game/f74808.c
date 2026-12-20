/* FUNC 0x74808 0x44 */
extern void billboard_write(int);

/* Switches the lamps of one side or both off. */
void billboard_lamp_off(int x)
{
    if (x == 0) {
        billboard_write(0x97);
    } else {
        if (x != 1)
            billboard_write(0x97);
        billboard_write(0x9f);
    }
}
