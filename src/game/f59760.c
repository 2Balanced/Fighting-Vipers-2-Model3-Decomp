/* FUNC 0x59760 0x210 */
/* RODATA 0xB0EC8 */
/* DATA 0x279648 */
extern int sub_mode_mask;
extern unsigned int win_streak;
extern unsigned char who_plays, champion;
extern unsigned short D_152914[], D_152988[], D_1529FC[], D_152A70[], D_152AE4[], D_152B58[], D_152BCC[], D_152C40[], D_152CB4[], D_152D28[], D_152D9C[];
extern unsigned short D_152E10[], D_152E84[], D_152EF8[], D_152F6C[], D_152FE0[], D_153054[], D_1530C8[], D_15313C[], D_1531B0[], D_153224[], D_153298[];
extern void draw_tiles(unsigned short *s, short color, short x, short y, short f);

int D_279648 = 0;

/* The green figures in the upper corners, which show the state of the armour. The champion's takes
   another pose with every third win in a row up to 24, and at 69 and 77. */
void draw_body_figures(void)
{
    unsigned short n[2] = { 0, 0 };
    unsigned short *left[11] = {
        D_152914, D_152988, D_1529FC, D_152A70, D_152AE4, D_152B58, D_152BCC, D_152C40, D_152CB4, D_152D28, D_152D9C
    };
    unsigned short *right[11] = {
        D_152E10, D_152E84, D_152EF8, D_152F6C, D_152FE0, D_153054, D_1530C8, D_15313C, D_1531B0, D_153224, D_153298
    };

    if ((sub_mode_mask & 0x200000) || win_streak <= 1)
        D_279648 = win_streak;
    switch (who_plays) {
    case 1:
        break;
    case 2:
        break;
    case 3:
        if (champion != 0) {
            unsigned char k = champion - 1;

            if (D_279648 == 0x4D)
                n[k] = 10;
            else if (D_279648 == 0x45)
                n[k] = 9;
            else if (D_279648 > 0x17)
                n[k] = 8;
            else if (D_279648 > 0x14)
                n[k] = 7;
            else if (D_279648 > 0x11)
                n[k] = 6;
            else if (D_279648 > 0xE)
                n[k] = 5;
            else if (D_279648 > 0xB)
                n[k] = 4;
            else if (D_279648 > 8)
                n[k] = 3;
            else if (D_279648 > 5)
                n[k] = 2;
            else if (D_279648 > 2)
                n[k] = 1;
        }
        break;
    case 4:
        break;
    }
    draw_tiles(left[n[0]], 1, 0, 1, 0);
    draw_tiles(right[n[1]], 3, 0x39, 1, 0);
}
