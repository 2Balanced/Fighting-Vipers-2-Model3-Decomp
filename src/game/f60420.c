/* FUNC 0x60420 0x164 */
/* RODATA 0xB16E0 */
extern unsigned char D_58FDAA, D_58145E, D_58145F;
extern unsigned char D_279668[2];
extern signed char D_279670[2];
extern int D_581408;
extern unsigned short D_26FC54[];
extern signed char fighter_at_cursor(signed char);
extern void erase_picture(int, short, short, short);
extern void draw_picture(int, short, short, short);
extern void draw_tiles();

/* The names of the fighters chosen, and RANDOM MODE. */
void draw_select_names(void)
{
    unsigned short t[2][16] = {
        { 0xBE, 0xC0, 0xC3, 0xC4, 0xC6, 0xC8, 0xCA, 0xCC, 0xCE, 0xCE, 0xD0, 0xD2, 0xC1, 0xD4, 0xD6, 0xCE },
        { 0xBF, 0xC1, 0xC2, 0xC5, 0xC7, 0xC9, 0xCB, 0xCD, 0xCF, 0xCE, 0xD1, 0xD3, 0xC0, 0xD5, 0xD7, 0xCE },
    };

    if (D_58FDAA & 1) {
        if (D_279668[0] == 0xD)
            erase_picture(0xBE, 2, 0x1C, 0);
        else
            draw_picture(t[D_279670[0]][fighter_at_cursor(D_279668[0])], 2, 0x1C, 0);
    }
    if (D_58FDAA & 2) {
        if (D_279668[1] == 0xD)
            erase_picture(0xBE, 0x22, 0x1C, 0);
        else
            draw_picture(t[D_279670[1]][fighter_at_cursor(D_279668[1])], 0x22, 0x1C, 0);
    }
    if (D_58145E != 0 && D_581408 > 0xF && D_58145F == 0)
        draw_tiles(D_26FC54, 0x26, 0x15, 8, 0);
}
