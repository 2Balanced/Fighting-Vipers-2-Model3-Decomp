/* FUNC 0x7484C 0x44 */
extern void billboard_write(int);

/* Switches the lamps of one side or both on. Nothing calls it. */
void billboard_lamp_on(int type)
{
    if (type == 0)
        billboard_write(0x90);
    else {
        if (type != 1)
            billboard_write(0x90);
        billboard_write(0x98);
    }
}
