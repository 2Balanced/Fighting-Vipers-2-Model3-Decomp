/* FUNC 0x5E13C 0x370 */
/* RODATA 0xB144C */
extern unsigned char course_ways[];
extern void draw_picture(int, int, int, int);
extern void erase_tiles_zero(short, short, short, short, short);

/* As draw_match_title, for match n of the course and any fighter: the pictures of the ending. */
void draw_course_title(unsigned char n, unsigned char m)
{
    unsigned short a[2][11] = {
        { 0x0, 0x76, 0x80, 0x7A, 0x77, 0x75, 0x7C, 0x7D, 0x0, 0x79, 0x0 },
        { 0x0, 0x76, 0x80, 0x7E, 0x7F, 0x75, 0x78, 0x7B, 0x7B, 0x79, 0x0 }
    };
    unsigned short b[16] = {
        0x86, 0x81, 0x8D, 0x8F, 0x8E, 0x88, 0x87, 0x8C,
        0x8A, 0x82, 0x83, 0x85, 0x82, 0x89, 0x84, 0x82
    };
    int k;

    k = course_ways[n] != 0;
    draw_picture(a[k][n], 0, 4, 0);
    draw_picture(0x8B, 0, 0x28, 0);
    draw_picture(b[m], 0x20, 0x28, 0);
    erase_tiles_zero(0x40, 4, 0, 0, 0);
    erase_tiles_zero(0x40, 5, 0, 0x2C, 0);
    switch (n) {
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
}
