/* FUNC 0x59E24 0x4C0 */
/* RODATA 0xB0F60 */
/* DATA 0x279624 */
extern unsigned char D_279640, D_120554, round_winner, rounds_won_1, rounds_won_2, round_no;
extern unsigned char round_results[];
extern int rounds_to_win, game_flags, vblank_count, sub_mode_mask;
extern void draw_picture(int, int, int, int);

unsigned short D_279624 = 0x0000;
unsigned short D_279626 = 0x0000;

/* Draws a disc for each round won, or the sign SUPER K.O. in the place of two; those of the last winner
   glow. */
void draw_round_marks(void)
{
    unsigned short a[14] = { 2, 3, 4, 5, 6, 7, 8, 9, 8, 7, 6, 5, 4, 3 };
    unsigned short b[14] = { 0xB, 0xC, 0xD, 0xE, 0xF, 0x10, 0x11, 0x12, 0x11, 0x10, 0xF, 0xE, 0xD, 3 };
    unsigned short x1 = 0x19, x2 = 0x23;
    unsigned short i;

    if (sub_mode_mask & 0x20000) {
        if (vblank_count & 3) {
            switch (round_winner) {
            case 0:
                D_279624++;
                break;
            case 1:
                D_279626++;
                break;
            }
            if (D_279624 > 0xD)
                D_279624 = 0;
            if (D_279626 > 0xD)
                D_279626 = 0;
        }
    } else {
        D_279626 = 0;
        D_279624 = 0;
    }
    for (i = 0; i < rounds_to_win; i++)
        draw_picture(0xA, 0x19 - i * 2, 7, 0);
    for (i = 0; i < rounds_to_win; i++)
        draw_picture(0xA, i * 2 + 0x23, 7, 0);
    if (D_120554 == 0) {
        if (rounds_won_1 != 0) {
            for (i = 0; i < rounds_won_1; i++)
                draw_picture(a[D_279624], 0x19 - i * 2, 7, 0);
        }
        if (rounds_won_2 != 0) {
            for (i = 0; i < rounds_won_2; i++)
                draw_picture(a[D_279626], i * 2 + 0x23, 7, 0);
        }
    } else if (rounds_won_1 != 0 || rounds_won_2 != 0) {
        for (i = 0; i < round_no; i++) {
            switch (round_results[i + 1]) {
            case 1:
                draw_picture(a[D_279624], x1, 7, 0);
                x1 -= 2;
                break;
            case 2:
                draw_picture(b[D_279624], x1 - 2, 7, 0);
                x1 -= 4;
                break;
            case 3:
                draw_picture(a[D_279626], x2, 7, 0);
                x2 += 2;
                break;
            case 4:
                draw_picture(b[D_279626], x2, 7, 0);
                x2 += 4;
                break;
            case 0xFF:
                draw_picture(a[D_279624], x1, 7, 0);
                draw_picture(a[D_279626], x2, 7, 0);
                x1 -= 2;
                x2 += 2;
                break;
            }
        }
        if ((game_flags & 0x8000000) && D_279640 == 1) {
            draw_picture(0xA, x1 + 2, 7, 0);
            draw_picture(0xA, x2 - 2, 7, 0);
            round_results[round_no] = 0;
            D_279640 = 0;
        }
    }
}
