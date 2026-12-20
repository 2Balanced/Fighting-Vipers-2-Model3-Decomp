/* FUNC 0x52F28 0x38 */
/* RODATA 0xA24E0 */
extern void mtx_rot_x(int);

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void mtx_turn_x_rad(float a)
{
    mtx_rot_x(a * (32768.0 / 3.1415925f));
}
