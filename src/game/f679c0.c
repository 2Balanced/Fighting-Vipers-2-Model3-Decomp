/* FUNC 0x679C0 0x1C */
extern unsigned int D_5810C0;
extern float D_5810FC;

/* The strength of the light that comes from one direction. */
void light_set_direct(float x)
{
    D_5810FC = x;
    D_5810C0 |= 0x04000000;
}
