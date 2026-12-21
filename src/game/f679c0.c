/* FUNC 0x679C0 0x1C */
extern unsigned int pmg_flags;
extern float light_direct;

/* The strength of the light that comes from one direction. */
void light_set_direct(float x)
{
    light_direct = x;
    pmg_flags |= 0x04000000;
}
