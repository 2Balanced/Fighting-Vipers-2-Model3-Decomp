/* FUNC 0x52F60 0x38 */
/* RODATA 0xA24E8 */
extern void mtx_rot_y(int);

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void mtx_turn_y_rad(float a)
{
    mtx_rot_y(a * (32768.0 / 3.1415925f));
}
