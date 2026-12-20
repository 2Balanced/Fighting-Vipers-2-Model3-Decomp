/* FUNC 0x5DBA8 0x400 */
/* RODATA 0xB13C0 */
extern unsigned short D_273E88[], D_273EDC[], D_273F30[], D_273F84[], D_273FD8[], D_27402C[],
    D_274080[], D_2740D4[], D_2740F8[], D_27414C[], D_2741A0[], D_2741F4[];
extern const char D_B1050[];
extern unsigned char D_11F1A4, D_11F1A5, D_120557, D_58145A, D_580D7C;
extern signed char D_580D7A;
extern int D_581438;
extern void draw_tiles_clipped();
extern void draw_big_text(char *, short, short, short);
extern int sprintf(char *, const char *, ...);
extern void draw_slide_number(short, short);

/* Draws one of the two sliding lines, with the credits or the number of wins in it. */
void draw_slide_line(unsigned short no, short x)
{
    unsigned short *t[12] = {
        D_273E88, D_273EDC, D_273F30, D_273F84, D_273FD8, D_27402C,
        D_274080, D_2740D4, D_2740F8, D_27414C, D_2741A0, D_2741F4
    };
    char buf[16];
    short n, y;

    switch (no) {
    case 0x91:
        no = 0;
        break;
    case 0x92:
        no = 1;
        break;
    case 0x93:
        no = 2;
        break;
    case 0x94:
        no = 3;
        break;
    case 0x95:
        no = 4;
        break;
    case 0x96:
        no = 5;
        break;
    case 0x97:
        no = 6;
        break;
    case 0x98:
        no = 7;
        break;
    case 0x99:
        no = 8;
        break;
    case 0x9A:
        no = 9;
        break;
    case 0x9B:
        no = 10;
        break;
    case 0x9C:
        no = 11;
        break;
    }
    switch (no) {
    case 2:
        draw_tiles_clipped(t[2], 0x2F, x, 1);
        x += 0x10;
        if (D_580D7C != 0 && D_58145A == 1)
            n = D_11F1A5;
        else
            n = D_11F1A4;
        draw_slide_number(n, x);
        if (D_580D7A > 1) {
            x++;
            if (n > 9)
                x++;
            sprintf(buf, "%s", D_B1050);
            {
                unsigned short u = x;
                short px = u;

                if (x > 0 && x < 0x40)
                    draw_big_text(buf, px, 1, 4);
            }
            n = D_580D7A;
            draw_slide_number(n, x + 1);
        }
        break;
    case 7:
        if (D_120557 == 0) {
            n = D_581438 / 100;
            y = x + 5;
            if (n > 0)
                draw_slide_number(n, y);
            n = D_581438 / 10;
            y++;
            if (n > 0)
                draw_slide_number(n, y);
            draw_slide_number(D_581438 % 10, y + 1);
            y = x + 8;
            draw_tiles_clipped(t[7], 0x2F, y, 1);
        } else {
            draw_tiles_clipped(t[11], 0x2F, x, 1);
            n = D_581438 / 100;
            x++;
            if (n > 0)
                draw_slide_number(n, x);
            n = D_581438 / 10;
            x++;
            if (n > 0)
                draw_slide_number(n, x);
            draw_slide_number(D_581438 % 10, x + 1);
        }
        break;
    case 9:
        if (D_120557 != 0)
            no = 10;
        else
            no = 9;
        draw_tiles_clipped(t[no], 0x2F, x, 1);
        break;
    default:
        draw_tiles_clipped(t[no], 0x2F, x, 1);
        break;
    }
}
