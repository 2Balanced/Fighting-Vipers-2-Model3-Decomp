/* FUNC 0x67BA4 0x40 */
extern int pmg_flags;
extern int set_light_angles();

/* The direction of the light, as angles. */
int light_set_angles(short a, short b, short c)
{
    pmg_flags |= 0x02000000;
    return set_light_angles(a, b, c);
}
