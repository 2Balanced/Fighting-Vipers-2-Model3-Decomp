/* FUNC 0x52F60 0x38 */
/* RODATA 0xA24E8 */
extern void F_2470(int);

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void F_52F60(float a)
{
    F_2470(a * (32768.0 / 3.1415925f));
}
