/* FUNC 0x67AA4 0x24 */
extern float fog_scroll_atten, fog_scroll_density;
extern unsigned int pmg_flags;

/* How much the fog covers the tile layer behind the 3D picture, and how much darker it gets. */
void fog_set_scroll(float a, float b)
{
    fog_scroll_atten = a;
    fog_scroll_density = b;
    pmg_flags |= 7;
}
