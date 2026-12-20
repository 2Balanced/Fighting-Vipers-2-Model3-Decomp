/* FUNC 0x67A08 0x24 */
extern unsigned int D_5810C0;
extern float D_581134, D_581158;

/* The strength of the light that is everywhere, and the same for the fog. */
void light_set_ambient(float a, float b)
{
    D_581134 = a;
    D_581158 = b;
    D_5810C0 |= 0x1000000;
}
