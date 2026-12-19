/* FUNC 0x52FD0 0x118 */
/* RODATA 0xA24F8 */
extern short F_293C(float);
extern short F_2AA4(float, float);

void F_52FD0(short *out)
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
        out[1] = F_293C(-f22);
        if (-f22 > 0.0)
            out[2] = F_2AA4(f24, f27);
        else
            out[2] = -F_2AA4(f24, f27);
    } else {
        out[0] = F_2AA4(f28, f25);
        out[1] = F_293C(-f22);
        out[2] = F_2AA4(f20, f21);
    }
}
