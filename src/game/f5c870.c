/* FUNC 0x5C870 0x1B8 */
/* RODATA 0xB1148 */
#include "player.h"

extern Player *player0_ptr, *player1_ptr;
extern short super_ko_glow_step;
extern char super_ko_upper_0[], super_ko_upper_1[], super_ko_upper_2[], super_ko_upper_3[],
    super_ko_upper_4[], super_ko_upper_5[], super_ko_upper_6[];
extern char super_ko_lower_0[], super_ko_lower_1[], super_ko_lower_2[], super_ko_lower_3[],
    super_ko_lower_4[], super_ko_lower_5[], super_ko_lower_6[];
extern void copy_tile_colors(char *, int, int, int);

/* The body figure glows while a fighter can do the super K.O. */
void glow_super_ko_colors(void)
{
    char *a[12] = { super_ko_upper_0, super_ko_upper_1, super_ko_upper_2, super_ko_upper_3, super_ko_upper_4,
        super_ko_upper_5,
                    super_ko_upper_6, super_ko_upper_5, super_ko_upper_4, super_ko_upper_3, super_ko_upper_2,
                    super_ko_upper_1 };
    char *b[12] = { super_ko_lower_0, super_ko_lower_1, super_ko_lower_2, super_ko_lower_3, super_ko_lower_4,
        super_ko_lower_5,
                    super_ko_lower_6, super_ko_lower_5, super_ko_lower_4, super_ko_lower_3, super_ko_lower_2,
                    super_ko_lower_1 };

    if (player0_ptr->flag & 0x800) {
        copy_tile_colors(a[super_ko_glow_step], 1, 0, 0x14);
        copy_tile_colors(b[super_ko_glow_step], 1, 1, 0x14);
        copy_tile_colors(a[super_ko_glow_step], 2, 0, 0x14);
        copy_tile_colors(b[super_ko_glow_step], 2, 1, 0x14);
    }
    if (player1_ptr->flag & 0x800) {
        copy_tile_colors(a[super_ko_glow_step], 3, 0, 0x14);
        copy_tile_colors(b[super_ko_glow_step], 3, 1, 0x14);
        copy_tile_colors(a[super_ko_glow_step], 4, 0, 0x14);
        copy_tile_colors(b[super_ko_glow_step], 4, 1, 0x14);
    }
    if (++super_ko_glow_step > 11)
        super_ko_glow_step = 0;
}
