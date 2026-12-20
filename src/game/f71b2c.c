/* FUNC 0x71B2C 0x210 */
/* RODATA 0xB41E0 */
extern unsigned char D_5818A2;
extern unsigned int D_580B88;
extern float D_5810FC, D_581134, D_581158;
extern float D_580B8C, D_580B90, D_580B94;
extern float D_580B98, D_580B9C, D_580BA0;
extern float D_580BA4, D_580BA8, D_580BAC;
extern float D_580BB0, D_580BB4, D_580BB8;
extern void light_set_direct(float x);
extern void light_set_ambient(float a, float b);

/* The light goes out and comes back within eleven frames. */
void light_flash_step(void)
{
    if (D_5818A2 != 0) {
        D_580B88 = 11;
        D_5818A2 = 0;
        D_580BA4 = D_580B8C = D_5810FC;
        D_580BA8 = D_580B90 = D_581134;
        D_580BAC = D_580B94 = D_581158;
        D_580B98 = 0.0 - D_580BA4;
        D_580B9C = 0.0 - D_580BA8;
        D_580BA0 = 0.0 - D_580BAC;
        D_580BB0 = (D_580BA4 - 0.0) / 10.0;
        D_580BB4 = (D_580BA8 - 0.0) / 10.0;
        D_580BB8 = (D_580BAC - 0.0) / 10.0;
    }
    if (D_580B88 != 0) {
        if (D_580B88 > 10) {
            D_580B8C += D_580B98;
            D_580B90 += D_580B9C;
            D_580B94 += D_580BA0;
        } else {
            D_580B8C += D_580BB0;
            D_580B90 += D_580BB4;
            D_580B94 += D_580BB8;
        }
        if (--D_580B88 == 0) {
            D_580B8C = D_580BA4;
            D_580B90 = D_580BA8;
            D_580B94 = D_580BAC;
        }
        light_set_direct(D_580B8C);
        light_set_ambient(D_580B90, D_580B94);
    }
}
