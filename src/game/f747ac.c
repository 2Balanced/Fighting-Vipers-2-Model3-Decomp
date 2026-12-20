/* FUNC 0x747AC 0x5C */
extern int billboard_write(int);

/* Takes the number of wins off: side 0, side 1 or both. */
void billboard_clear_wins(int x)
{
    if (x == 0) {
        billboard_write(0x1f);
        billboard_write(0x3f);
    } else {
        if (x != 1) {
            billboard_write(0x1f);
            billboard_write(0x3f);
        }
        billboard_write(0x5f);
        billboard_write(0x7f);
    }
}
