/* FUNC 0x5B08C 0xFC */
extern unsigned char D_58145F, D_58145C, D_581456;
extern unsigned int D_5813F0;
extern void draw_sudden_death(void);
extern void draw_picture(int, int, int, int);

/* ROUND and its number, in the survival mode the number of the opponent; or SUDDEN DEATH. */
void draw_round_number(void)
{
    if (D_58145F == 0) {
        if (D_5813F0 & 0x8000000) {
            draw_sudden_death();
        } else {
            draw_picture(0x2d, 0xd, 0xf, 0);
            draw_picture(D_581456 + 0x18, 0x29, 0x17, 0);
        }
    } else {
        unsigned char a = (unsigned)D_58145C / 10;
        unsigned char b = (unsigned)D_58145C % 10;
        draw_picture(0x2d, 0xd, 0xf, 0);
        if (a == 0) {
            draw_picture(b + 0x18, 0x29, 0x17, 0);
        } else {
            draw_picture(a + 0x18, 0x29, 0x17, 0);
            draw_picture(b + 0x23, 0x30, 0x17, 0);
        }
    }
}
