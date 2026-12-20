/* FUNC 0x67BA4 0x40 */
extern int D_5810C0;
extern int set_light_angles();

/* The direction of the light, as angles. */
int light_set_angles(short a, short b, short c)
{
    D_5810C0 |= 0x02000000;
    return set_light_angles(a, b, c);
}
