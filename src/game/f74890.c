/* FUNC 0x74890 0x44 */
extern void billboard_write(int);

/* Lets the lamps of one side or both blink. */
void billboard_lamp_fast(int x)
{
    if (x == 0) {
        billboard_write(0x93);
    } else {
        if (x != 1)
            billboard_write(0x93);
        billboard_write(0x9b);
    }
}
