/* FUNC 0x67AC8 0x44 */
extern int D_5810C0, D_581140, D_581144, D_581148;
extern float D_58114C, D_581150, D_581154;

/* The fog: colour, density, the light left in it and its offset (den, atn and ofs in the debug
   window). */
void fog_set(int a, int b, int c, float x, float y, float z)
{
    int f = D_5810C0;

    D_581140 = a;
    D_581144 = b;
    D_581148 = c;
    D_58114C = x;
    D_581150 = y;
    D_581154 = z;
    D_5810C0 = f | 7;
}
