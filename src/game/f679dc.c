/* FUNC 0x679DC 0x2C */
extern int D_5810C0;
extern float D_581100, D_581104, D_581108;

/* The direction of the light, as a vector. */
void light_set_direction(float a, float b, float c)
{
    int t = D_5810C0;

    D_581100 = a;
    D_581104 = b;
    D_581108 = c;
    D_5810C0 = t | 0x2000000;
}
