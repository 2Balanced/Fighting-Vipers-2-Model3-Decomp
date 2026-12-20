/* FUNC 0x61F44 0x1AC */
/* RODATA 0xB1850 */
extern unsigned int D_580A28, D_58FD54;
extern float D_5810FC, D_581134, D_581158;
extern float D_580A2C, D_580A30, D_580A34, D_580A38, D_580A3C, D_580A40;
extern void light_set_direct();
extern void light_set_ambient();

/* Takes the light in 64 frames to what it is behind the pages of the attract mode: 1.0 direct and
   0.3 all around. */
void adv_dim_light(void)
{
    if (D_580A28 == 0)
        return;
    if (D_58FD54 == D_580A28 + 0x40) {
        D_580A2C = D_5810FC;
        D_580A30 = D_581134;
        D_580A34 = D_581158;
        D_580A38 = (1.0 - D_5810FC) / 64.0;
        D_580A3C = (0.3 - D_581134) / 64.0;
        D_580A40 = (0.3 - D_581158) / 64.0;
    } else if (D_580A28 <= D_58FD54 && D_58FD54 < D_580A28 + 0x40) {
        D_580A2C += D_580A38;
        D_580A30 += D_580A3C;
        D_580A34 += D_580A40;
        light_set_direct(D_580A2C);
        light_set_ambient(D_580A30, D_580A34);
    } else if (D_58FD54 < D_580A28) {
        light_set_direct(1.0);
        light_set_ambient(0.3, 0.3);
    }
}
