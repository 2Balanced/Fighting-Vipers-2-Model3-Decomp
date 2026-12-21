/* FUNC 0x3B294 0xD98 */
/* DATA 0x27463C */

/* The four tile layers */

#include "picture.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int tile_reg_08, layer_priority, TILE_REGS[], tile_colors_requested, fight_tiles_requested;
extern char TILE_LAYER_0[], TILE_LAYER_2[], TILE_SCROLL_0[], TILE_SCROLL_1[], TILE_SCROLL_2[];
extern char TILE_SCROLL_3[], TILE_RAM[], TILE_LAYER_1[], TILE_LAYER_3[], TILE_MASKS[], layer_0_scroll[];
extern char layer_1_scroll[], layer_2_scroll[], layer_3_scroll[];
extern Picture CROM_PICTURES[];
extern short tileset_places[], layer_1[], layer_2[], layer_3[], text_layer[];

extern void init_tile_map_regs(void);
extern void send_mode_colors(void);
extern void send_fight_tiles(void);
extern void load_tileset_at(int, int);
extern void load_tiles_adv(void);
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern void copy_word_block_bswap(char *, char *, int);
extern void fill_word_block(void *, int, int);
extern void fill_word_block_bswap(char *, int, int);

void tilemap_reset_scroll(void);
void layer_reset_line_scroll(int);
void tilemap_load_tiles(void);
void clear_screen(void);
void tilemap_fill_masks(void);
void tilemap_set_normal(void);
void tilemap_send(void);
void tilemap_pack_scroll(void);

/* Sets up the two-dimensional layers and clears them. */
void tilemap_init(void)
{
    tile_reg_08 = 0xEF;
    TILE_REGS[2] = 0xEF;
    layer_priority = 0x300;
    tilemap_reset_scroll();
    layer_reset_line_scroll(0);
    layer_reset_line_scroll(1);
    layer_reset_line_scroll(2);
    layer_reset_line_scroll(3);
    tilemap_load_tiles();
    clear_screen();
    tilemap_fill_masks();
    tilemap_set_normal();
    tilemap_send();
}

int line_scroll_layers = 0;

/* State of the tile generator

   What the 2D layers show: a copy of the registers with their places and colours, which
   tilemap_pack_scroll puts together from the halves below. */

int layer_2_requested = 0;

int tile_reg_08 = 0;

int unused_after_tile_reg_08[] = {0, 0, 0};

int layer_priority = 0;

int layer_brightness_0 = 0;

int layer_brightness_1 = 0;

int layer_0_place = 0;

int layer_1_place = 0;

int layer_2_place = 0;

int layer_3_place = 0;

short layer_0_y = 0;

short layer_0_x = 0;

short layer_1_y = 0;

short layer_1_x = 0;

short layer_2_y = 0;

short layer_2_x = 0;

short layer_3_y = 0;

short layer_3_x = 0;

/* Sends the text and the layers that have changed to the tile chip, in the gap between two
   frames. */
void tilemap_send(void)
{
    init_tile_map_regs();
    if (layer_2_requested == 0)
        copy_word_block_bswap(TILE_LAYER_0, text_layer, 0x800);
    else {
        copy_word_block_bswap(TILE_LAYER_2, layer_2, 0x800);
        layer_2_requested = 0;
    }
    if (line_scroll_layers & 1)
        copy_word_block_bswap(TILE_SCROLL_0, layer_0_scroll, 0x100);
    if (line_scroll_layers & 2)
        copy_word_block_bswap(TILE_SCROLL_1, layer_1_scroll, 0x100);
    if (line_scroll_layers & 4)
        copy_word_block_bswap(TILE_SCROLL_2, layer_2_scroll, 0x100);
    if (line_scroll_layers & 8)
        copy_word_block_bswap(TILE_SCROLL_3, layer_3_scroll, 0x100);
    if (tile_colors_requested != 0)
        send_mode_colors();
    if (fight_tiles_requested != 0) {
        send_fight_tiles();
        fight_tiles_requested = 0;
    }
}

/* Nothing. game_frame calls it first in every frame, before the inputs are read. */
void game_frame_empty(void)
{
}

/* Nothing. end_frame calls it in every frame, after the debug windows are drawn. */
void end_frame_empty(void)
{
}

/* Clears the tile memory and loads the font and the tile sets of the attract mode. */
void tilemap_load_tiles(void)
{
    fill_word_block_bswap(TILE_RAM, 0x3D800, 0);
    load_tileset_at(0, 0);
    load_tileset_at(0x12, 0x32);
    load_tiles_adv();
}

/* fill_word_block returns nothing: declared int, the call is scheduled differently. */

/* Fills the text layer with spaces. */
void clear_text_layer(void)
{
    fill_word_block(text_layer, 0x800, 0x200020);
}

/* Fills layer 1 with spaces. */
void clear_layer_1(void)
{
    fill_word_block(TILE_LAYER_1, 0x800, 0x200020);
}

/* Fills layer 2 with spaces. */
void clear_layer_2(void)
{
    fill_word_block_bswap(TILE_LAYER_2, 0x800, 0x200020);
}

/* Fills the copy of layer 2 in memory with spaces. */
void clear_layer_2_copy(void)
{
    fill_word_block_bswap(layer_2, 0x800, 0x200020);
}

/* Fills layer 3 with spaces. */
void clear_layer_3(void)
{
    fill_word_block_bswap(TILE_LAYER_3, 0x800, 0x200020);
}

/* Clears the text layer and layer 1. */
void clear_layers_0_1(void)
{
    clear_text_layer();
    clear_layer_1();
}

/* Clears layers 2 and 3. Nothing calls it. */
void clear_layers_2_3(void)
{
    clear_layer_2();
    clear_layer_3();
}

/* Clears the text layer and layer 2. */
void clear_layers_0_2(void)
{
    clear_text_layer();
    clear_layer_2();
}

/* Clears layers 1 and 3. Nothing calls it. */
void clear_layers_1_3(void)
{
    clear_layer_1();
    clear_layer_3();
}

/* Clears all four layers. Nothing calls it. */
void clear_all_layers(void)
{
    clear_text_layer();
    clear_layer_1();
    clear_layer_2();
    clear_layer_3();
}

/* Clears all four layers in the tile chip, and the text layer in memory. The copy of layer 2 in memory
   stays. */
void clear_screen(void)
{
    clear_text_layer();
    clear_layer_1();
    fill_word_block_bswap(&TILE_LAYER_0, 0x800, 0x200020);
    fill_word_block_bswap(&TILE_LAYER_2, 0x800, 0x200020);
    clear_layer_2();
    clear_layer_3();
}

/* Fills the table at 0xF10F7000 with ones. */
void tilemap_fill_masks(void)
{
    fill_word_block_bswap(TILE_MASKS, 0x400, -1);
}

/* Sets the scroll of all four layers to 0. */
void tilemap_reset_scroll(void)
{
    short zero = 0;

    layer_0_y = zero;
    layer_0_x = zero;
    layer_1_y = zero;
    layer_1_x = zero;
    layer_2_y = zero;
    layer_2_x = zero;
    layer_3_y = zero;
    layer_3_x = zero;
    tilemap_pack_scroll();
}

unsigned char layer_0_on = 1;

unsigned char layer_1_on = 1;

unsigned char layer_2_on = 1;

unsigned char layer_3_on = 1;

unsigned char layer_0_line_scroll = 0;

unsigned char layer_1_line_scroll = 0;

unsigned char layer_2_line_scroll = 0;

unsigned char layer_3_line_scroll = 0;

/* Packs the scroll and the switches of the four layers into the words for their registers. */
void tilemap_pack_scroll(void)
{
    layer_0_place = (layer_0_y << 16) | (layer_0_x & 0x1FF) | (layer_0_on << 31) | (layer_0_line_scroll << 15);
    layer_1_place = (layer_1_y << 16) | (layer_1_x & 0x1FF) | (layer_1_on << 31) | (layer_1_line_scroll << 15);
    layer_2_place = (layer_2_y << 16) | (layer_2_x & 0x1FF) | (layer_2_on << 31) | (layer_2_line_scroll << 15);
    layer_3_place = (layer_3_y << 16) | (layer_3_x & 0x1FF) | (layer_3_on << 31) | (layer_3_line_scroll << 15);
}

/* The line scrolls of the four tile layers in memory, 256 words each. */
int *layer_scrolls[] = {layer_0_scroll, layer_1_scroll, layer_2_scroll, layer_3_scroll};

/* Where they lie in the tile memory. */
int layer_scroll_places[] = {0xF10F6000, 0xF10F6400, 0xF10F6800, 0xF10F6C00};

/* The text being written

   print_int and print_float put a text together here before they draw it. */

char print_buffer[128] = "ZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZ";

/* Resets the line scroll of layer i, in memory and in the tile chip. */
void layer_reset_line_scroll(int i)
{
    fill_word_block(layer_scrolls[i], 0x100, 0x80008000);
    copy_word_block_bswap(layer_scroll_places[i], layer_scrolls[i], 0x100);
}

/* Sets both words for the brightness of the layers to 0x7F7F7F. Nothing calls it. */
void tilemap_set_white(void)
{
    layer_brightness_0 = 0x7F7F7F;
    layer_brightness_1 = 0x7F7F7F;
}

/* Sets both words for the brightness of the layers to 0, the colours as they are. */
void tilemap_set_normal(void)
{
    layer_brightness_0 = 0;
    layer_brightness_1 = 0;
}

/* Sets both words for the brightness of the layers to 0x808080. Nothing calls it. */
void tilemap_set_black(void)
{
    int mask = 0x808080;

    layer_brightness_0 = mask;
    layer_brightness_1 = mask;
}

/* Writes the number b with the format a at (c, d). */
void print_int(int a, int b, int c, int d)
{
    sprintf(print_buffer, a, b);
    draw_text(print_buffer, text_layer, c, d, 0, 0);
}

/* Writes the number d with the format fmt at (b, c). d arrives in f1 and is passed on untouched:
   the crset before the call says a double goes in an FP register. */
void print_float(char *fmt, double d, int b, int c)
{
    sprintf(print_buffer, fmt, d);
    draw_text(print_buffer, text_layer, b, c, 0, 0);
}

/* Puts picture n at (x, y) of a layer. */
void draw_picture(int n, short x, short y, short layer)
{
    unsigned short *map, *dst, *src, *q;
    int i, j, w, h, c;

    switch (layer) {
    case 1:
        map = layer_1;
        break;
    case 2:
        map = layer_2;
        break;
    case 3:
        map = layer_3;
        break;
    case 0:
    default:
        map = text_layer;
        break;
    }
    src = (CROM_PICTURES + n)->map;
    w = *src++;
    h = *src++;
    dst = map + (y * 64 + x);
    c = tileset_places[CROM_PICTURES[n].set] << 4;
    for (i = 0; i < h; i++, dst += 64) {
        q = dst;
        for (j = 0; j < w; j++)
            *q++ = *src++ + c;
    }
    if (layer == 2)
        layer_2_requested = 1;
}

/* Puts picture n on the text layer; columns beyond the screen are left out. */
void draw_picture_clipped(int n, short x, short y)
{
    unsigned short *p;
    int w, h, i, j, c, row;
    unsigned int col;

    p = (CROM_PICTURES + n)->map;
    w = *p++;
    h = *p++;
    c = tileset_places[CROM_PICTURES[n].set] << 4;
    row = y;
    for (j = 0; j < h; j++, row++) {
        col = x;
        for (i = 0; i < w; i++, col++) {
            if (col <= 0x3E)
                text_layer[row * 64 + col] = *p++ + c;
            else
                p++;
        }
    }
}

/* Puts a block of tiles (width, height, tiles) at (x, y) of a layer. */
void draw_tiles(unsigned short *s, short color, short x, short y, short mode)
{
    short *p;
    int i, j, w, h, c;

    switch (mode) {
    case 1:
        p = layer_1;
        break;
    case 2:
        p = layer_2;
        break;
    case 3:
        p = layer_3;
        break;
    case 0:
    default:
        p = text_layer;
        break;
    }
    c = color << 8;
    w = *s++;
    h = *s++;
    p += y * 64 + x;
    for (i = 0; i < h; i++) {
        short *q = p;
        for (j = 0; j < w; j++)
            *q++ = *s++ + c;
        p += 64;
    }
    if (mode == 2)
        layer_2_requested = 1;
}

/* Puts a block of tiles on the text layer, without the columns beyond the edges of the screen. */
void draw_tiles_clipped(unsigned short *p, short pal, short x, short y)
{
    int w, h, i, j, c, row;
    unsigned int col;

    w = *p++;
    h = *p++;
    c = pal << 8;
    row = y;
    for (j = 0; j < h; j++, row++) {
        col = x;
        for (i = 0; i < w; i++, col++) {
            if (col <= 0x3E)
                text_layer[row * 64 + col] = *p++ + c;
            else
                p++;
        }
    }
}

/* Puts spaces where picture n was. */
void erase_picture(int n, short x, short y, short mode)
{
    short *p;
    unsigned short *s;
    int i, j, w, h;

    switch (mode) {
    case 1:
        p = layer_1;
        break;
    case 2:
        p = layer_2;
        break;
    case 3:
        p = layer_3;
        break;
    case 0:
    default:
        p = text_layer;
        break;
    }
    s = CROM_PICTURES[n].map;
    w = s[0];
    h = s[1];
    p += y * 64 + x;
    for (i = 0; i < h; i++) {
        short *q = p;
        for (j = 0; j < w; j++)
            *q++ = 0x20;
        p += 64;
    }
    if (mode == 2)
        layer_2_requested = 1;
}

/* Fills a block of w by h tiles with spaces. */
void erase_tiles(short w, short h, short x, short y, short type)
{
    short *p, *q;
    int row, col;

    switch (type) {
    case 0:
        p = text_layer;
        break;
    case 1:
        p = layer_1;
        break;
    case 2:
        p = layer_2;
        break;
    case 3:
        p = layer_3;
        break;
    default:
        p = text_layer;
        break;
    }
    p += (y << 6) + x;
    for (row = 0; row < h; row++) {
        q = p;
        for (col = 0; col < w; col++)
            *q++ = 0x20;
        p += 64;
    }
    if (type == 2)
        layer_2_requested = 1;
}

/* Fills a block of w by h tiles with zeros. */
void erase_tiles_zero(short w, short h, short x, short y, short mode)
{
    short *p;
    int i, j;

    switch (mode) {
    case 1:
        p = layer_1;
        break;
    case 2:
        p = layer_2;
        break;
    case 3:
        p = layer_3;
        break;
    case 0:
    default:
        p = text_layer;
        break;
    }
    p += y * 64 + x;
    for (i = 0; i < h; i++) {
        short *q = p;
        for (j = 0; j < w; j++)
            *q++ = 0;
        p += 64;
    }
    if (mode == 2)
        layer_2_requested = 1;
}
