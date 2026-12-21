/* FUNC 0x5DBA8 0x400 */
/* RODATA 0xB13C0 */
extern unsigned short tiles_line_challenger[], tiles_line_champion[], tiles_line_credits[],
    tiles_line_free_play[], tiles_line_insert_coin[], tiles_line_insert_more[],
    tiles_line_press_start[], tiles_line_streak_jp[], tiles_line_survival[], tiles_line_waiting_jp[],
    tiles_line_waiting[], tiles_line_streak[];
extern const char D_B1050[];
extern unsigned char credit1, credit2, country, who_plays, chute_type;
extern signed char credit_to_start;
extern int win_streak;
extern void draw_tiles_clipped();
extern void draw_big_text(char *, short, short, short);
extern int sprintf(char *, const char *, ...);
extern void draw_slide_number(short, short);

/* Draws one of the two sliding lines, with the credits or the number of wins in it. */
void draw_slide_line(unsigned short no, short x)
{
    unsigned short *t[12] = {
        tiles_line_challenger, tiles_line_champion, tiles_line_credits, tiles_line_free_play,
        tiles_line_insert_coin, tiles_line_insert_more,
        tiles_line_press_start, tiles_line_streak_jp, tiles_line_survival, tiles_line_waiting_jp,
        tiles_line_waiting, tiles_line_streak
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
        if (chute_type != 0 && who_plays == 1)
            n = credit2;
        else
            n = credit1;
        draw_slide_number(n, x);
        if (credit_to_start > 1) {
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
            n = credit_to_start;
            draw_slide_number(n, x + 1);
        }
        break;
    case 7:
        if (country == 0) {
            n = win_streak / 100;
            y = x + 5;
            if (n > 0)
                draw_slide_number(n, y);
            n = win_streak / 10;
            y++;
            if (n > 0)
                draw_slide_number(n, y);
            draw_slide_number(win_streak % 10, y + 1);
            y = x + 8;
            draw_tiles_clipped(t[7], 0x2F, y, 1);
        } else {
            draw_tiles_clipped(t[11], 0x2F, x, 1);
            n = win_streak / 100;
            x++;
            if (n > 0)
                draw_slide_number(n, x);
            n = win_streak / 10;
            x++;
            if (n > 0)
                draw_slide_number(n, x);
            draw_slide_number(win_streak % 10, x + 1);
        }
        break;
    case 9:
        if (country != 0)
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
