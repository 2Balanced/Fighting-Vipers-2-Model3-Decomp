/* FUNC 0x67A50 0x54 */
extern unsigned int pmg_flags, spot_ysize, spot_xsize, spot_color, spot_fog_color;
extern float spot_y, spot_x, spot_extent, spot_start;

/* The spotlight: two colours, size, place on the screen, where it starts and how far it reaches.
   Nothing calls it. */
void light_set_spot(int a, int b, int c, int d, float e, float f, float g, float h)
{
    spot_color = a;
    spot_fog_color = b;
    spot_xsize = c;
    spot_ysize = d;
    spot_x = e;
    spot_y = f;
    spot_start = g;
    spot_extent = h;
    pmg_flags |= 0x1000000;
}
