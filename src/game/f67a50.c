/* FUNC 0x67A50 0x54 */
extern unsigned int D_5810C0, D_58111C, D_581120, D_581128, D_58112C;
extern float D_581114, D_581118, D_581124, D_581130;

/* The spotlight: two colours, size, place on the screen, where it starts and how far it reaches.
   Nothing calls it. */
void light_set_spot(int a, int b, int c, int d, float e, float f, float g, float h)
{
    D_581128 = a;
    D_58112C = b;
    D_581120 = c;
    D_58111C = d;
    D_581118 = e;
    D_581114 = f;
    D_581130 = g;
    D_581124 = h;
    D_5810C0 |= 0x1000000;
}
