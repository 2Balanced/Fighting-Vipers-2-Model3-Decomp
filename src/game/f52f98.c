/* FUNC 0x52F98 0x38 */
/* RODATA 0xA24F0 */
extern void mtx_rot_z(int);

/* Rotation by an angle in radians; the library takes 0x10000 to a turn. */
void mtx_turn_z_rad(float a)
{
    mtx_rot_z(a * (32768.0 / 3.1415925f));
}
