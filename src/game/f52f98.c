/* FUNC 0x52F98 0x38 */
/* RODATA 0xA24F0 */
extern void F_24F0(int);

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void F_52F98(float a)
{
    F_24F0(a * (32768.0 / 3.1415925f));
}
