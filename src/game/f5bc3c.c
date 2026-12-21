/* FUNC 0x5BC3C 0x414 */
/* RODATA 0xB108C */
#include "player.h"

extern Player *player0_ptr, *player1_ptr;
extern unsigned char course_ways[];
extern unsigned char who_plays, match_no, stage_no;
extern void clear_text_layer(void);
extern void draw_picture(int, int, int, int);
extern void erase_tiles_zero(short, short, short, short, short);

/* Before a fight: the stage, the opponent and the course so far; between two players both names. */
void draw_match_title(void)
{
    unsigned short a[17] = {
        0x0, 0x80, 0x77, 0x7B, 0x79, 0x78, 0x75, 0x7A,
        0x7D, 0x76, 0x7E, 0x7F, 0x7C, 0x0, 0x0, 0x0,
        0x0
    };
    unsigned short b[16] = {
        0x86, 0x81, 0x8D, 0x8F, 0x8E, 0x88, 0x87, 0x8C,
        0x8A, 0x82, 0x83, 0x85, 0x89, 0x89, 0x84, 0x82
    };
    unsigned short c[2][16] = {
        { 0xBE, 0xC0, 0xC3, 0xC4, 0xC6, 0xC8, 0xCA, 0xCC,
          0xCE, 0xCE, 0xD0, 0xD2, 0xD4, 0xD4, 0xD6, 0xCE },
        { 0xBF, 0xC1, 0xC2, 0xC5, 0xC7, 0xC9, 0xCB, 0xCD,
          0xCF, 0xCE, 0xD1, 0xD3, 0xD5, 0xD5, 0xD7, 0xCE }
    };
    Player *p;

    clear_text_layer();
    if (who_plays != 3) {
        draw_picture(a[stage_no], 0, 4, 0);
        draw_picture(0x8B, 0, 0x28, 0);
        if (who_plays == 1)
            p = player1_ptr;
        else
            p = player0_ptr;
        draw_picture(b[p->chara], 0x20, 0x28, 0);
        switch (match_no) {
        case 0:
            break;
        case 1:
            draw_picture(0xAA, 0x5, 0x28, 0);
            break;
        case 2:
            draw_picture(0xAB, 0x5, 0x28, 0);
            break;
        case 3:
            if (course_ways[3] == 0)
                draw_picture(0xAC, 0x5, 0x28, 0);
            else
                draw_picture(0xAD, 0x5, 0x28, 0);
            break;
        case 4:
            if (course_ways[4] == 0)
                draw_picture(0xAE, 0x5, 0x28, 0);
            else
                draw_picture(0xAF, 0x5, 0x28, 0);
            break;
        case 5:
            if (course_ways[4] == 0)
                draw_picture(0xB2, 0x5, 0x28, 0);
            else
                draw_picture(0xB3, 0x5, 0x28, 0);
            break;
        case 6:
            if (course_ways[4] == 0)
                draw_picture(0xB0, 0x5, 0x28, 0);
            else
                draw_picture(0xB1, 0x5, 0x28, 0);
            if (course_ways[6] == 0)
                draw_picture(0xB4, 0x14, 0x28, 0);
            else
                draw_picture(0xB5, 0x14, 0x28, 0);
            break;
        case 7:
            if (course_ways[4] == 0)
                draw_picture(0xB0, 0x5, 0x28, 0);
            else
                draw_picture(0xB1, 0x5, 0x28, 0);
            if (course_ways[6] == 0)
                draw_picture(0xB6, 0x14, 0x28, 0);
            else if (course_ways[7] == 0)
                draw_picture(0xB7, 0x14, 0x28, 0);
            else
                draw_picture(0xB8, 0x14, 0x28, 0);
            break;
        case 8:
            if (course_ways[4] == 0)
                draw_picture(0xB0, 0x5, 0x28, 0);
            else
                draw_picture(0xB1, 0x5, 0x28, 0);
            draw_picture(0xB9, 0x14, 0x28, 0);
            break;
        case 9:
            if (course_ways[4] == 0)
                draw_picture(0xB0, 0x5, 0x28, 0);
            else
                draw_picture(0xB1, 0x5, 0x28, 0);
            if (course_ways[6] == 0)
                draw_picture(0xBA, 0x14, 0x28, 0);
            else if (course_ways[7] == 0)
                draw_picture(0xBB, 0x14, 0x28, 0);
            else if (course_ways[8] == 0)
                draw_picture(0xBC, 0x14, 0x28, 0);
            else
                draw_picture(0xBD, 0x14, 0x28, 0);
            break;
        }
        erase_tiles_zero(0x40, 4, 0, 0, 0);
        erase_tiles_zero(0x40, 5, 0, 0x2C, 0);
    } else {
        p = player0_ptr;
        draw_picture(c[p->color][p->chara], 1, 1, 0);
        p = player1_ptr;
        draw_picture(c[p->color][p->chara], 0x21, 0x27, 0);
    }
}
