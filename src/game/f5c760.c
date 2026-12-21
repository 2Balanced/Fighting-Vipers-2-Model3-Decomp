/* FUNC 0x5C760 0x110 */
extern int main_mode_mask, sko_image_timer, rounds_to_win;
extern unsigned char super_ko_option, round_winner, rounds_won_before_1, rounds_won_before_2, D_58FDB7;
extern unsigned short tiles_judge_ko[];
extern void clear_text_layer(void), draw_super_ko_win(void);
extern void draw_tiles(unsigned short *, short, short, short, short);
extern void draw_picture(int, int, int, int);

/* After a super K.O.: what is written over the picture, SUPER K.O. first and then its worth. */
void draw_super_ko_judgement(void)
{
    int t;
    unsigned char n;

    if (!(main_mode_mask & 0xC0000)) {
        clear_text_layer();
        t = sko_image_timer;
        if (t > 0xE0)
            return;
        if (t > 0x80 && t <= 0xE0) {
            if (super_ko_option == 0 || D_58FDB7 == 1)
                draw_tiles(tiles_judge_ko, 8, 0xC, 0x15, 0);
            else
                draw_picture(0x9D, 8, 0x12, 0);
        } else if (t > 1 && t <= 0x80) {
            if (super_ko_option != 0 && D_58FDB7 != 1) {
                if (round_winner == 0)
                    n = rounds_won_before_1;
                else
                    n = rounds_won_before_2;
                if ((unsigned char)(rounds_to_win - n) > 1)
                    draw_super_ko_win();
            }
        }
    }
}
