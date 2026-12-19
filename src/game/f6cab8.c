/* FUNC 0x6CAB8 0xF4 */
/* RODATA 0xB2730 */
extern void F_1FC0(void);
extern void F_2610(float, float, float);
extern void F_6B3C(int);
extern void F_201C(void);

/* Draws object 0x12D4 at 7 x 7 points from (-s/2, -s/2), s / n apart. */
void F_6CAB8(int n, float s)
{
    float x, z, d;
    int i, j;

    d = s / n;
    z = -s / 2;
    for (i = 0; i <= 6; i++) {
        x = -s / 2;
        for (j = 0; j <= 6; j++) {
            F_1FC0();
            F_2610(x, 0.0f, z);
            F_6B3C(0x12D4);
            F_201C();
            x += d;
        }
        z += d;
    }
}
