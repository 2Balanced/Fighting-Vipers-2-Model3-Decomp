/* FUNC 0x67AC8 0x44 */
extern int pmg_flags, fog_r, fog_g, fog_b;
extern float fog_density, fog_atten, fog_offset;

/* The fog: colour, density, the light left in it and its offset (den, atn and ofs in the debug
   window). */
void fog_set(int a, int b, int c, float x, float y, float z)
{
    int f = pmg_flags;

    fog_r = a;
    fog_g = b;
    fog_b = c;
    fog_density = x;
    fog_atten = y;
    fog_offset = z;
    pmg_flags = f | 7;
}
