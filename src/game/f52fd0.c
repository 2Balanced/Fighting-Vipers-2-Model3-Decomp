/* FUNC 0x52FD0 0x118 */
/* RODATA 0xA24F8 */
extern short asin_angle(float);
extern short atan2_angle(float, float);

/* Works out the three angles of the matrix in use. */
void mtx_get_angles(short *out)
{
    register float f20 asm("fr20");
    register float f21 asm("fr21");
    register float f22 asm("fr22");
    register float f24 asm("fr24");
    register float f25 asm("fr25");
    register float f27 asm("fr27");
    register float f28 asm("fr28");

    if ((float)__builtin_fabs(f22) >= 0.9999998807907104) {
        out[0] = 0;
        out[1] = asin_angle(-f22);
        if (-f22 > 0.0)
            out[2] = atan2_angle(f24, f27);
        else
            out[2] = -atan2_angle(f24, f27);
    } else {
        out[0] = atan2_angle(f28, f25);
        out[1] = asin_angle(-f22);
        out[2] = atan2_angle(f20, f21);
    }
}
