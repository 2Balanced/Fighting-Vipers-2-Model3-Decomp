/* FUNC 0x5D690 0x15C */
extern int *D_7511C, *D_75120;
extern int D_580E28, D_581438;
extern unsigned char D_58145A;
extern unsigned short D_15330C[];
extern void erase_tiles(short, short, short, short, short);
extern void draw_tiles(unsigned short *, short, short, short, short);

/* The blinking SUPER K.O. ! of each fighter who can do it. */
void draw_super_ko_signs(void)
{
    int *p;

    p = D_7511C;
    if ((*p & 0x4000800) == 0x800) {
        erase_tiles(0x1E, 2, 0, 1, 0);
        if ((D_580E28 & 0x1F) <= 0x18)
            draw_tiles(D_15330C, 0x2E, 6, 1, 0);
        else
            erase_tiles(0x18, 2, 5, 1, 0);
    } else if (D_58145A == 1 || (D_58145A == 3 && D_581438 == 0))
        erase_tiles(0x18, 2, 5, 1, 0);
    p = D_75120;
    if ((*p & 0x4000800) == 0x800) {
        if ((D_580E28 & 0x1F) <= 0x18)
            draw_tiles(D_15330C, 0x2E, 0x23, 1, 0);
        else
            erase_tiles(0x18, 2, 0x23, 1, 0);
    } else if (D_58145A == 2 || (D_58145A == 3 && D_581438 == 0))
        erase_tiles(0x18, 2, 0x23, 1, 0);
}
