/* FUNC 0x3C57C 0x17B0 */
/* RODATA 0xA12D8 */

/* The tiles and colours of each screen */

#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern unsigned char country;
extern char adv_tile_colors[], layer_2[], TILE_RAM[], TILE_LAYER_2[];
extern int tile_colors_requested, layer_priority, layer_2_requested, TILE_COLORS[];

extern void fill_word_block(void *, int, int);
extern void copy_word_block_bswap(void *, void *, int);
extern void load_tile_colors(char *, int);
extern int load_tileset_at(int, int);
extern int load_tileset_colors(int, int);
extern void load_tileset_tiles(int, int);

/* The tile set of each fighter

   One row for each costume, one column for each fighter. The sets of both players are loaded
   side by side, player 1 at tile 0x2C0 and player 2 at tile 0x2D0. */

/* The number of the tile set, by costume and fighter. */
const unsigned short fighter_name_tiles[][16] = {
    {33, 35, 38, 39, 41, 43, 45, 47, 49, 49, 51, 53, 55, 55, 57, 49},
    {34, 36, 37, 40, 42, 44, 46, 48, 50, 49, 52, 54, 56, 56, 58, 49},
};

/* Loads the tile sets of the status display, tiles and colours. Nothing calls it. */
void load_tiles_fight(void)
{
    load_tileset_at(0x45, 1);
    load_tileset_at(0x46, 3);
    load_tileset_at(0xe, 5);
    load_tileset_at(0xf, 6);
    load_tileset_at(3, 7);
    load_tileset_at(0x4f, 8);
    load_tileset_at(6, 0xb);
    load_tileset_at(8, 0xf);
    load_tileset_at(0xa, 0x12);
    load_tileset_at(0xb, 0x14);
    load_tileset_at(0xc, 0x15);
    load_tileset_at(0x10, 0x16);
    load_tileset_at(0x13, 0x17);
    load_tileset_at(0xd, 0x19);
    load_tileset_at(0x20, 0x1a);
    load_tileset_at(0x16, 0x1b);
    load_tileset_at(0x17, 0x22);
    load_tileset_at(0x3b, 0x28);
    load_tileset_at(0x3c, 0x29);
    load_tileset_at(0x3d, 0x2a);
    load_tileset_at(0x3e, 0x2b);
    load_tileset_at(0x1a, 0x2c);
    load_tileset_at(0x43, 0x2e);
}

/* Loads the tiles of the status display. */
void load_fight_tiles(void)
{
    load_tileset_tiles(0x45, 1);
    load_tileset_tiles(0x46, 3);
    load_tileset_tiles(0xE, 5);
    load_tileset_tiles(0xF, 6);
    load_tileset_tiles(3, 7);
    load_tileset_tiles(0x4F, 8);
    load_tileset_tiles(6, 0xB);
    load_tileset_tiles(8, 0xF);
    load_tileset_tiles(0xA, 0x12);
    load_tileset_tiles(0xB, 0x14);
    load_tileset_tiles(0xC, 0x15);
    load_tileset_tiles(0x10, 0x16);
    load_tileset_tiles(0x13, 0x17);
    load_tileset_tiles(0xD, 0x19);
    load_tileset_tiles(0x20, 0x1A);
    load_tileset_tiles(0x16, 0x1B);
    load_tileset_tiles(0x17, 0x22);
    load_tileset_tiles(0x3B, 0x28);
    load_tileset_tiles(0x3C, 0x29);
    load_tileset_tiles(0x3D, 0x2A);
    load_tileset_tiles(0x3E, 0x2B);
    load_tileset_tiles(0x1A, 0x2C);
    load_tileset_tiles(0x43, 0x2E);
}

/* Loads the colours of the status display. */
void load_fight_colors(void)
{
    load_tileset_colors(0x45, 1);
    load_tileset_colors(0x46, 3);
    load_tileset_colors(0xe, 5);
    load_tileset_colors(0xf, 6);
    load_tileset_colors(3, 7);
    load_tileset_colors(0x4f, 8);
    load_tileset_colors(6, 0xb);
    load_tileset_colors(8, 0xf);
    load_tileset_colors(0xa, 0x12);
    load_tileset_colors(0xb, 0x14);
    load_tileset_colors(0xc, 0x15);
    load_tileset_colors(0x10, 0x16);
    load_tileset_colors(0x13, 0x17);
    load_tileset_colors(0xd, 0x19);
    load_tileset_colors(0x20, 0x1a);
    load_tileset_colors(0x16, 0x1b);
    load_tileset_colors(0x17, 0x22);
    load_tileset_colors(0x3b, 0x28);
    load_tileset_colors(0x3c, 0x29);
    load_tileset_colors(0x3d, 0x2a);
    load_tileset_colors(0x3e, 0x2b);
    load_tileset_colors(0x1a, 0x2c);
    load_tileset_colors(0x43, 0x2e);
}

/* Loads the tile sets of the choice of a fighter, tiles and colours. Nothing calls it. */
void load_tiles_select(void)
{
    load_tileset_at(0x21, 0x1);
    load_tileset_at(0x23, 0x2);
    load_tileset_at(0x25, 0x3);
    load_tileset_at(0x27, 0x4);
    load_tileset_at(0x29, 0x5);
    load_tileset_at(0x2B, 0x6);
    load_tileset_at(0x2D, 0x7);
    load_tileset_at(0x2F, 0x8);
    load_tileset_at(0x31, 0x9);
    load_tileset_at(0x33, 0xA);
    load_tileset_at(0x35, 0xB);
    load_tileset_at(0x37, 0xC);
    load_tileset_at(0x39, 0xD);
    load_tileset_at(0x22, 0xE);
    load_tileset_at(0x24, 0xF);
    load_tileset_at(0x26, 0x10);
    load_tileset_at(0x28, 0x11);
    load_tileset_at(0x2A, 0x12);
    load_tileset_at(0x2C, 0x13);
    load_tileset_at(0x2E, 0x14);
    load_tileset_at(0x30, 0x15);
    load_tileset_at(0x32, 0x16);
    load_tileset_at(0x34, 0x17);
    load_tileset_at(0x36, 0x18);
    load_tileset_at(0x38, 0x19);
    load_tileset_at(0x3A, 0x1A);
    load_tileset_at(0xD, 0x1B);
    load_tileset_at(0x5, 0x1C);
    load_tileset_at(0x1D, 0x24);
    load_tileset_at(0x58, 0x26);
}

/* Loads the tiles of the choice of a fighter. */
void load_select_tiles(void)
{
    load_tileset_tiles(0x21, 0x1);
    load_tileset_tiles(0x23, 0x2);
    load_tileset_tiles(0x25, 0x3);
    load_tileset_tiles(0x27, 0x4);
    load_tileset_tiles(0x29, 0x5);
    load_tileset_tiles(0x2B, 0x6);
    load_tileset_tiles(0x2D, 0x7);
    load_tileset_tiles(0x2F, 0x8);
    load_tileset_tiles(0x31, 0x9);
    load_tileset_tiles(0x33, 0xA);
    load_tileset_tiles(0x35, 0xB);
    load_tileset_tiles(0x37, 0xC);
    load_tileset_tiles(0x39, 0xD);
    load_tileset_tiles(0x22, 0xE);
    load_tileset_tiles(0x24, 0xF);
    load_tileset_tiles(0x26, 0x10);
    load_tileset_tiles(0x28, 0x11);
    load_tileset_tiles(0x2A, 0x12);
    load_tileset_tiles(0x2C, 0x13);
    load_tileset_tiles(0x2E, 0x14);
    load_tileset_tiles(0x30, 0x15);
    load_tileset_tiles(0x32, 0x16);
    load_tileset_tiles(0x34, 0x17);
    load_tileset_tiles(0x36, 0x18);
    load_tileset_tiles(0x38, 0x19);
    load_tileset_tiles(0x3A, 0x1A);
    load_tileset_tiles(0xD, 0x1B);
    load_tileset_tiles(0x5, 0x1C);
    load_tileset_tiles(0x1D, 0x24);
    load_tileset_tiles(0x58, 0x26);
}

/* Loads the colours of the choice of a fighter. */
void load_select_colors(void)
{
    load_tileset_colors(0x21, 0x1);
    load_tileset_colors(0x23, 0x2);
    load_tileset_colors(0x25, 0x3);
    load_tileset_colors(0x27, 0x4);
    load_tileset_colors(0x29, 0x5);
    load_tileset_colors(0x2B, 0x6);
    load_tileset_colors(0x2D, 0x7);
    load_tileset_colors(0x2F, 0x8);
    load_tileset_colors(0x31, 0x9);
    load_tileset_colors(0x33, 0xA);
    load_tileset_colors(0x35, 0xB);
    load_tileset_colors(0x37, 0xC);
    load_tileset_colors(0x39, 0xD);
    load_tileset_colors(0x22, 0xE);
    load_tileset_colors(0x24, 0xF);
    load_tileset_colors(0x26, 0x10);
    load_tileset_colors(0x28, 0x11);
    load_tileset_colors(0x2A, 0x12);
    load_tileset_colors(0x2C, 0x13);
    load_tileset_colors(0x2E, 0x14);
    load_tileset_colors(0x30, 0x15);
    load_tileset_colors(0x32, 0x16);
    load_tileset_colors(0x34, 0x17);
    load_tileset_colors(0x36, 0x18);
    load_tileset_colors(0x38, 0x19);
    load_tileset_colors(0x3A, 0x1A);
    load_tileset_colors(0xD, 0x1B);
    load_tileset_colors(0x5, 0x1C);
    load_tileset_colors(0x1D, 0x24);
    load_tileset_colors(0x58, 0x26);
}

/* Loads the tile sets of the attract mode, tiles and colours. */
void load_tiles_adv(void)
{
    int v;

    load_tileset_at(0x1D, 1);
    load_tileset_at(0x57, 3);
    load_tileset_at(0x14, 4);
    load_tileset_at(0x1B, 7);
    load_tileset_at(0x1E, 0xE);
    load_tileset_at(0x1F, 0x12);
    load_tileset_at(0x52, 0x13);
    load_tileset_at(0x53, 0x14);
    load_tileset_at(0x3F, 0x15);
    load_tileset_at(0x41, 8);
    if (country == 0) {
        load_tileset_at(0x51, 0x1D);
        v = 0x42;
    } else {
        load_tileset_at(0x50, 0x1D);
        v = 0x4E;
    }
    load_tileset_at(v, 0x20);
    load_tileset_at(0x49, 0x25);
    load_tileset_at(0x47, 0x26);
    load_tileset_at(0xD, 0x2E);
    load_tileset_at(0x59, 0x2F);
    load_tileset_at(0x9, 0x30);
    load_tile_colors(adv_tile_colors, 0x2F);
}

/* Loads the tiles of the attract mode. */
void load_adv_tiles(void)
{
    int v;

    load_tileset_tiles(0x1d, 1);
    load_tileset_tiles(0x57, 3);
    load_tileset_tiles(0x14, 4);
    load_tileset_tiles(0x1b, 7);
    load_tileset_tiles(0x1e, 0xe);
    load_tileset_tiles(0x1f, 0x12);
    load_tileset_tiles(0x52, 0x13);
    load_tileset_tiles(0x53, 0x14);
    load_tileset_tiles(0x3f, 0x15);
    load_tileset_tiles(0x41, 8);
    if (country == 0) {
        load_tileset_tiles(0x51, 0x1d);
        v = 0x42;
    } else {
        load_tileset_tiles(0x50, 0x1d);
        v = 0x4e;
    }
    load_tileset_tiles(v, 0x20);
    load_tileset_tiles(0x49, 0x25);
    load_tileset_tiles(0x47, 0x26);
    load_tileset_tiles(0xd, 0x2e);
    load_tileset_tiles(0x59, 0x2f);
    load_tileset_tiles(9, 0x30);
}

/* Loads the colours of the attract mode. */
void load_adv_colors(void)
{
    int v;

    load_tileset_colors(0x1D, 1);
    load_tileset_colors(0x57, 3);
    load_tileset_colors(0x14, 4);
    load_tileset_colors(0x1B, 7);
    load_tileset_colors(0x1E, 0xE);
    load_tileset_colors(0x1F, 0x12);
    load_tileset_colors(0x52, 0x13);
    load_tileset_colors(0x53, 0x14);
    load_tileset_colors(0x3F, 0x15);
    load_tileset_colors(0x41, 8);
    if (country == 0) {
        load_tileset_colors(0x51, 0x1D);
        v = 0x42;
    } else {
        load_tileset_colors(0x50, 0x1D);
        v = 0x4E;
    }
    load_tileset_colors(v, 0x20);
    load_tileset_colors(0x49, 0x25);
    load_tileset_colors(0x47, 0x26);
    load_tileset_colors(0xD, 0x2E);
    load_tileset_colors(0x59, 0x2F);
    load_tileset_colors(0x9, 0x30);
    load_tile_colors(adv_tile_colors, 0x2F);
}

/* Loads the tile sets with the names of both fighters. Nothing calls it. */
void load_tiles_fighter_names(Player *a, Player *b)
{
    load_tileset_at(fighter_name_tiles[a->color][a->chara], 0x2c);
    load_tileset_at(fighter_name_tiles[b->color][b->chara], 0x2d);
}

/* Loads the tiles of both fighters' names. */
void load_fighter_name_tiles(Player *a, Player *b)
{
    load_tileset_tiles(fighter_name_tiles[a->color][a->chara], 0x2c);
    load_tileset_tiles(fighter_name_tiles[b->color][b->chara], 0x2d);
}

/* Loads the colours of both fighters' names. */
void load_fighter_name_colors(Player *a, Player *b)
{
    load_tileset_colors(fighter_name_tiles[a->color][a->chara], 0x2c);
    load_tileset_colors(fighter_name_tiles[b->color][b->chara], 0x2d);
}

/* Asks for the colours of the new screen, which are loaded in the gap between two frames. */
void request_tile_colors(void)
{
    tile_colors_requested = 1;
}

/* Loads the tile sets that SUPER K.O. shows with the move, tiles and colours. Nothing calls it. */
void load_tiles_super_ko(void)
{
    load_tileset_at(0x1a, 0x2c);
    load_tileset_at(0x1c, 0x2e);
    load_tileset_at(0x4a, 0xf);
}

/* Loads the tiles that SUPER K.O. shows with the move. */
void load_super_ko_tiles(void)
{
    load_tileset_tiles(0x1a, 0x2c);
    load_tileset_tiles(0x1c, 0x2e);
    load_tileset_tiles(0x4a, 0xf);
}

/* Loads the colours of the tiles that SUPER K.O. shows with the move. */
void load_super_ko_colors(void)
{
    load_tileset_colors(0x1a, 0x2c);
    load_tileset_colors(0x1c, 0x2e);
    load_tileset_colors(0x4a, 0xf);
}

/* Loads the tile sets that SUPER K.O. has replaced, tiles and colours. Nothing calls it. */
void load_tiles_after_super_ko(void)
{
    load_tileset_at(0x43, 0x2E);
    load_tileset_at(0x59, 0x2F);
    load_tileset_at(9, 0x30);
    load_tileset_at(8, 0xF);
}

/* Loads the tiles that SUPER K.O. has replaced. */
void load_after_super_ko_tiles(void)
{
    load_tileset_tiles(0x43, 0x2E);
    load_tileset_tiles(0x59, 0x2F);
    load_tileset_tiles(9, 0x30);
    load_tileset_tiles(8, 0xF);
}

/* Loads the colours of the tiles that SUPER K.O. has replaced. */
void load_after_super_ko_colors(void)
{
    load_tileset_colors(0x43, 0x2E);
    load_tileset_colors(0x59, 0x2F);
    load_tileset_colors(9, 0x30);
    load_tileset_colors(8, 0xF);
    load_tile_colors(adv_tile_colors, 0x2F);
}

/* Loads the tile sets of the test mode, tiles and colours. */
void load_tiles_test_mode(void)
{
    load_tileset_at(0xD, 1);
    load_tileset_at(0x4B, 2);
}

/* Loads the tiles of the test mode. Nothing calls it. */
void load_test_mode_tiles(void)
{
    load_tileset_tiles(13, 1);
    load_tileset_tiles(0x4B, 2);
}

/* Loads the colours of the test mode. Nothing calls it. */
void load_test_mode_colors(void)
{
    load_tileset_colors(13, 1);
    load_tileset_colors(0x4B, 2);
}

/* Loads the tiles and colours of the ending. Nothing calls it. */
void load_tiles_ending(void)
{
    load_tileset_at(0x20, 2);
    load_tileset_at(0x16, 3);
    load_tileset_at(0x17, 0xa);
    load_tileset_at(0x54, 0xf);
    load_tileset_at(0x4c, 0x13);
}

/* Loads the tiles of the ending. */
void load_ending_tiles(void)
{
    load_tileset_tiles(0x20, 2);
    load_tileset_tiles(0x16, 3);
    load_tileset_tiles(0x17, 0xa);
    load_tileset_tiles(0x54, 0xf);
    load_tileset_tiles(0x4c, 0x13);
}

/* Loads the colours of the ending. Nothing calls it. */
void load_ending_colors(void)
{
    load_tileset_colors(0x20, 2);
    load_tileset_colors(0x16, 3);
    load_tileset_colors(0x17, 0xa);
    load_tileset_colors(0x54, 0xf);
    load_tileset_colors(0x4c, 0x13);
}

/* Gets the tile layers ready for a picture that fills the screen. */
void tilemap_show_crom_picture(void)
{
    layer_priority = 0xF00;
    fill_word_block(layer_2, 0x800, 0);
    fill_word_block(TILE_RAM, 0x10, 0xF0F0F0F);
    TILE_COLORS[15] = 0;
    layer_2_requested = 1;
}

/* Makes the first tile empty again. */
void tilemap_set_tile_0_empty(void)
{
    fill_word_block(TILE_RAM, 0x10, 0);
    TILE_COLORS[15] = 0;
}

/* Fills the first tile with colour 15. */
void tilemap_set_tile_0_filled(void)
{
    fill_word_block(TILE_RAM, 0x10, 0xF0F0F0F);
    TILE_COLORS[15] = 0;
}

/* Loads the tile sets for the end of the game, tiles and colours. Nothing calls it. */
void load_tiles_over(void)
{
    load_tileset_at(7, 0x14);
    load_tileset_at(0x55, 0x2c);
    load_tileset_at(0x40, 0x17);
}

/* Loads the tiles for the end of the game. */
void load_over_tiles(void)
{
    load_tileset_tiles(7, 0x14);
    load_tileset_tiles(0x55, 0x2C);
    load_tileset_tiles(0x40, 0x17);
}

/* Loads the colours for the end of the game. */
void load_over_colors(void)
{
    load_tileset_colors(7, 0x14);
    load_tileset_colors(0x55, 0x2C);
    load_tileset_colors(0x40, 0x17);
}

/* Loads the tile set for continuing, tiles and colours. Nothing calls it. */
int load_tiles_continue(void)
{
    return load_tileset_at(0x55, 0x2C);
}

/* Loads the tiles for continuing. */
void load_continue_tiles(void)
{
    load_tileset_tiles(0x55, 0x2C);
}

/* Loads the colours for continuing. */
int load_continue_colors(void)
{
    return load_tileset_colors(0x55, 0x2C);
}

/* Sends layer 2 to the tile chip. */
void send_layer_2(void)
{
    copy_word_block_bswap(TILE_LAYER_2, layer_2, 0x800);
}

/* Has layer 2 sent in the gap between two frames. Nothing calls it. */
void request_layer_2(void)
{
    layer_2_requested = 1;
}

/* Loads the tile sets for entering a name, tiles and colours. Nothing calls it. */
void load_tiles_name(void)
{
    load_tileset_at(0x48, 0xa);
    load_tileset_at(0x4d, 0x15);
    load_tileset_at(0x56, 0x21);
    load_tileset_at(0xb, 0x22);
}

/* Loads the tiles for entering a name. */
void load_name_tiles(void)
{
    load_tileset_tiles(0x48, 0xA);
    load_tileset_tiles(0x4D, 0x15);
    load_tileset_tiles(0x56, 0x21);
    load_tileset_tiles(0xB, 0x22);
}

/* Loads the colours for entering a name. */
void load_name_colors(void)
{
    load_tileset_colors(0x48, 0xA);
    load_tileset_colors(0x4D, 0x15);
    load_tileset_colors(0x56, 0x21);
    load_tileset_colors(0xB, 0x22);
}

/* Loads the tiles and colours of the film: the fighters' names and the background of the staff.
   Nothing calls it. */
void load_tiles_demo(void)
{
    load_tileset_at(0x21, 0xa);
    load_tileset_at(0x23, 0xb);
    load_tileset_at(0x26, 0xc);
    load_tileset_at(0x27, 0xd);
    load_tileset_at(0x29, 0xe);
    load_tileset_at(0x2b, 0xf);
    load_tileset_at(0x2d, 0x10);
    load_tileset_at(0x2f, 0x11);
    load_tileset_at(0x31, 0x12);
    load_tileset_at(0x33, 0x13);
    load_tileset_at(0x35, 0x14);
    load_tileset_at(0x37, 0x15);
    load_tileset_at(0x4c, 0x16);
}

/* Loads the tiles of the film. */
void load_demo_tiles(void)
{
    load_tileset_tiles(0x21, 0xA);
    load_tileset_tiles(0x23, 0xB);
    load_tileset_tiles(0x26, 0xC);
    load_tileset_tiles(0x27, 0xD);
    load_tileset_tiles(0x29, 0xE);
    load_tileset_tiles(0x2B, 0xF);
    load_tileset_tiles(0x2D, 0x10);
    load_tileset_tiles(0x2F, 0x11);
    load_tileset_tiles(0x31, 0x12);
    load_tileset_tiles(0x33, 0x13);
    load_tileset_tiles(0x35, 0x14);
    load_tileset_tiles(0x37, 0x15);
    load_tileset_tiles(0x4C, 0x16);
}

/* Loads the colours of the film. */
void load_demo_colors(void)
{
    load_tileset_colors(0x21, 0xA);
    load_tileset_colors(0x23, 0xB);
    load_tileset_colors(0x26, 0xC);
    load_tileset_colors(0x27, 0xD);
    load_tileset_colors(0x29, 0xE);
    load_tileset_colors(0x2B, 0xF);
    load_tileset_colors(0x2D, 0x10);
    load_tileset_colors(0x2F, 0x11);
    load_tileset_colors(0x31, 0x12);
    load_tileset_colors(0x33, 0x13);
    load_tileset_colors(0x35, 0x14);
    load_tileset_colors(0x37, 0x15);
    load_tileset_colors(0x4C, 0x16);
}

/* Loads the tiles and colours of the rankings and of the pages that explain. Nothing calls it. */
void load_tiles_adv_pages(void)
{
    load_tileset_at(0x1e, 0xe);
    load_tileset_at(0x1f, 0x12);
    load_tileset_at(0x52, 0x13);
    load_tileset_at(0x53, 0x14);
    load_tileset_at(0x3f, 0x15);
    if (country == 0) {
        load_tileset_at(0x51, 0x1d);
        load_tileset_at(0x42, 0x20);
    } else {
        load_tileset_at(0x50, 0x1d);
        load_tileset_at(0x4e, 0x20);
    }
    load_tileset_at(0x49, 0x25);
}

/* Loads the tiles of the rankings and of the pages that explain. */
void load_adv_page_tiles(void)
{
    load_tileset_tiles(0x1E, 0xE);
    load_tileset_tiles(0x1F, 0x12);
    load_tileset_tiles(0x52, 0x13);
    load_tileset_tiles(0x53, 0x14);
    load_tileset_tiles(0x3F, 0x15);
    if (country == 0) {
        load_tileset_tiles(0x51, 0x1D);
        load_tileset_tiles(0x42, 0x20);
    } else {
        load_tileset_tiles(0x50, 0x1D);
        load_tileset_tiles(0x4E, 0x20);
    }
    load_tileset_tiles(0x49, 0x25);
}

/* Loads the colours of the rankings and of the pages that explain. */
void load_adv_page_colors(void)
{
    load_tileset_colors(0x1E, 0xE);
    load_tileset_colors(0x1F, 0x12);
    load_tileset_colors(0x52, 0x13);
    load_tileset_colors(0x53, 0x14);
    load_tileset_colors(0x3F, 0x15);
    if (country == 0) {
        load_tileset_colors(0x51, 0x1D);
        load_tileset_colors(0x42, 0x20);
    } else {
        load_tileset_colors(0x50, 0x1D);
        load_tileset_colors(0x4E, 0x20);
    }
    load_tileset_colors(0x49, 0x25);
}
