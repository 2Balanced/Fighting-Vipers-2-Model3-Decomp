/* FUNC 0x67AA4 0x24 */
extern float D_581138, D_58113C;
extern unsigned int D_5810C0;

/* How much the fog covers the tile layer behind the 3D picture, and how much darker it gets. */
void fog_set_scroll(float a, float b)
{
    D_581138 = a;
    D_58113C = b;
    D_5810C0 |= 7;
}
