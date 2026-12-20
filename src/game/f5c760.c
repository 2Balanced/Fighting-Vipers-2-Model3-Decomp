/* FUNC 0x5C760 0x110 */
extern int D_58FD4C, D_58FD80;
extern unsigned char D_120554, D_58142F, D_581453, D_581890, D_581891, D_58FDB7;
extern unsigned short D_237350[];
extern void clear_text_layer(void), draw_super_ko_win(void);
extern void draw_tiles(unsigned short *, short, short, short, short);
extern void draw_picture(int, int, int, int);

/* After a super K.O.: what is written over the picture, SUPER K.O. first and then its worth. */
void draw_super_ko_judgement(void)
{
    int t;
    unsigned char n;

    if (!(D_58FD4C & 0xC0000)) {
        clear_text_layer();
        t = D_58FD80;
        if (t > 0xE0)
            return;
        if (t > 0x80 && t <= 0xE0) {
            if (D_120554 == 0 || D_58FDB7 == 1)
                draw_tiles(D_237350, 8, 0xC, 0x15, 0);
            else
                draw_picture(0x9D, 8, 0x12, 0);
        } else if (t > 1 && t <= 0x80) {
            if (D_120554 != 0 && D_58FDB7 != 1) {
                if (D_581453 == 0)
                    n = D_581890;
                else
                    n = D_581891;
                if ((unsigned char)(D_58142F - n) > 1)
                    draw_super_ko_win();
            }
        }
    }
}
