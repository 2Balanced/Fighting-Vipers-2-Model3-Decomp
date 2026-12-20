/* FUNC 0x5C870 0x1B8 */
/* RODATA 0xB1148 */
#include "player.h"

extern Player *D_7511C, *D_75120;
extern short D_279630;
extern char D_277C04[], D_277C64[], D_277CC4[], D_277D24[], D_277D84[], D_277DE4[], D_277E44[];
extern char D_277C34[], D_277C94[], D_277CF4[], D_277D54[], D_277DB4[], D_277E14[], D_277E74[];
extern void copy_tile_colors(char *, int, int, int);

/* The body figure glows while a fighter can do the super K.O. */
void glow_super_ko_colors(void)
{
    char *a[12] = { D_277C04, D_277C64, D_277CC4, D_277D24, D_277D84, D_277DE4,
                    D_277E44, D_277DE4, D_277D84, D_277D24, D_277CC4, D_277C64 };
    char *b[12] = { D_277C34, D_277C94, D_277CF4, D_277D54, D_277DB4, D_277E14,
                    D_277E74, D_277E14, D_277DB4, D_277D54, D_277CF4, D_277C94 };

    if (D_7511C->flag & 0x800) {
        copy_tile_colors(a[D_279630], 1, 0, 0x14);
        copy_tile_colors(b[D_279630], 1, 1, 0x14);
        copy_tile_colors(a[D_279630], 2, 0, 0x14);
        copy_tile_colors(b[D_279630], 2, 1, 0x14);
    }
    if (D_75120->flag & 0x800) {
        copy_tile_colors(a[D_279630], 3, 0, 0x14);
        copy_tile_colors(b[D_279630], 3, 1, 0x14);
        copy_tile_colors(a[D_279630], 4, 0, 0x14);
        copy_tile_colors(b[D_279630], 4, 1, 0x14);
    }
    if (++D_279630 > 11)
        D_279630 = 0;
}
