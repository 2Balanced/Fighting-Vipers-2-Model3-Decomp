/* FUNC 0x67A08 0x24 */
extern unsigned int pmg_flags;
extern float light_ambient, fog_ambient;

/* The strength of the light that is everywhere, and the same for the fog. */
void light_set_ambient(float a, float b)
{
    light_ambient = a;
    fog_ambient = b;
    pmg_flags |= 0x1000000;
}
