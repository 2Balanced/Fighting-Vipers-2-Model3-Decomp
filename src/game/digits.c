/* FUNC 0x3C02C 0x550 */
/* RODATA 0xA11B8 */

/* Large digits and letters made of tiles */

#include "picture.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern Picture CROM_PICTURES[];
extern short text_layer[];    /* text map, 64 cells per row */
extern short tileset_places[];

/* Puts digit c of picture 91, three tiles wide and four high. */
void draw_digit_3x4(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    int i, j;

    src = (short *)CROM_PICTURES[91].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[91].set] * 16;
    src += c * 3;
    for (j = 0; j < 4; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 3; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 30;
    }
}

/* Puts digit c of picture 92, two tiles wide and four high. */
void draw_digit_2x4(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    int i, j;

    src = (short *)CROM_PICTURES[92].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[92].set] * 16;
    src += c * 2;
    for (j = 0; j < 4; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 2; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 20;
    }
}

/* Puts digit c of picture 62, three tiles wide and two high. */
void draw_digit_3x2(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    int i, j;

    src = (short *)CROM_PICTURES[62].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[62].set] * 16;
    src += c * 3;
    for (j = 0; j < 2; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 3; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 30;
    }
}

/* Puts letter c of picture 161, two tiles wide and three high. */
void draw_letter_2x3(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    short row, col;
    int i, j;

    row = c / 16;
    src = (short *)CROM_PICTURES[161].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[161].set] * 16;
    if (row != 0)
        src += row * 96;
    col = c - row * 16;
    src += col * 2;
    for (j = 0; j < 3; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 2; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 32;
    }
}

/* Puts letter c of picture 70, one tile wide and two high. */
void draw_letter_1x2(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    short row, col;
    int i, j;

    row = c / 16;
    src = (short *)CROM_PICTURES[70].map;
    src += 2;
    dst = &text_layer[y * 64 + x];
    pal = tileset_places[CROM_PICTURES[70].set] * 16;
    if (row != 0)
        src += row * 32;
    col = c - row * 16;
    src += col;
    for (j = 0; j < 2; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 1; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 16;
    }
}

/* Writes a text in letters of 1 by 2 tiles (mode 4) or 2 by 3 (all others). */
void draw_big_text(unsigned char *s, short x, short y, short mode)
{
    unsigned short tbl[144] = {
        0x0010, 0x0001, 0x0002, 0x0003, 0x0004, 0x0005, 0x0006, 0x0007,
        0x0008, 0x0009, 0x000A, 0x000B, 0x000C, 0x000D, 0x000E, 0x000F,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
        0x0000, 0x0011, 0x0012, 0x0013, 0x0014, 0x0015, 0x0016, 0x0017,
        0x0018, 0x0019, 0x001A, 0x001B, 0x001C, 0x001D, 0x001E, 0x001F,
        0x0020, 0x0021, 0x0022, 0x0023, 0x0024, 0x0025, 0x0026, 0x0027,
        0x0028, 0x0029, 0x002A, 0x002B, 0x002C, 0x002D, 0x002E, 0x002F,
        0x0030, 0x0031, 0x0032, 0x0033, 0x0034, 0x0035, 0x0036, 0x0037,
        0x0038, 0x0039, 0x003A, 0x003B, 0x003C, 0x003D, 0x003E, 0x003F,
        0x0040, 0x0041, 0x0042, 0x0043, 0x0044, 0x0045, 0x0046, 0x0047,
        0x0048, 0x0049, 0x004A, 0x004B, 0x004C, 0x004D, 0x004E, 0x004F,
        0x0050, 0x0051, 0x0052, 0x0053, 0x0054, 0x0055, 0x0056, 0x0057,
        0x0058, 0x0059, 0x005A, 0x005B, 0x005C, 0x005D, 0x005E, 0x005F,
        0x0060, 0x0061, 0x0062, 0x0063, 0x0064, 0x0065, 0x0066, 0x0067,
        0x0068, 0x0069, 0x006A, 0x006B, 0x006C, 0x006D, 0x006E, 0x006F,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    };
    unsigned char c;

    while (*s) {
        c = *s++;
        if (mode == 3) {
            draw_letter_2x3(tbl[c], x, y);
            x += 2;
        } else if (mode == 4) {
            draw_letter_1x2(tbl[c], x, y);
            x += 1;
        } else {
            draw_letter_2x3(tbl[c], x, y);
            x += 2;
        }
    }
}

/* Writes a text in large letters, without those beyond the edges of the screen. */
void draw_big_text_clipped(unsigned char *s, short x, short y, short mode)
{
    unsigned short tbl[144] = {
        0x0010, 0x0001, 0x0002, 0x0003, 0x0004, 0x0005, 0x0006, 0x0007,
        0x0008, 0x0009, 0x000A, 0x000B, 0x000C, 0x000D, 0x000E, 0x000F,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
        0x0000, 0x0011, 0x0012, 0x0013, 0x0014, 0x0015, 0x0016, 0x0017,
        0x0018, 0x0019, 0x001A, 0x001B, 0x001C, 0x001D, 0x001E, 0x001F,
        0x0020, 0x0021, 0x0022, 0x0023, 0x0024, 0x0025, 0x0026, 0x0027,
        0x0028, 0x0029, 0x002A, 0x002B, 0x002C, 0x002D, 0x002E, 0x002F,
        0x0030, 0x0031, 0x0032, 0x0033, 0x0034, 0x0035, 0x0036, 0x0037,
        0x0038, 0x0039, 0x003A, 0x003B, 0x003C, 0x003D, 0x003E, 0x003F,
        0x0040, 0x0041, 0x0042, 0x0043, 0x0044, 0x0045, 0x0046, 0x0047,
        0x0048, 0x0049, 0x004A, 0x004B, 0x004C, 0x004D, 0x004E, 0x004F,
        0x0050, 0x0051, 0x0052, 0x0053, 0x0054, 0x0055, 0x0056, 0x0057,
        0x0058, 0x0059, 0x005A, 0x005B, 0x005C, 0x005D, 0x005E, 0x005F,
        0x0060, 0x0061, 0x0062, 0x0063, 0x0064, 0x0065, 0x0066, 0x0067,
        0x0068, 0x0069, 0x006A, 0x006B, 0x006C, 0x006D, 0x006E, 0x006F,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
        0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
    };
    unsigned char c;

    while (*s) {
        c = *s++;
        if (mode == 3) {
            if (x >= 0 && x < 0x3F)
                draw_letter_2x3(tbl[c], x, y);
            x += 2;
        } else if (mode == 4) {
            if (x >= 0 && x < 0x3F)
                draw_letter_1x2(tbl[c], x, y);
            x += 1;
        } else {
            if (x >= 0 && x < 0x3F)
                draw_letter_2x3(tbl[c], x, y);
            x += 2;
        }
    }
}
