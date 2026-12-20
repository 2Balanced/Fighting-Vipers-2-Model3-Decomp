/* FUNC 0x5CDC4 0x15C */
#include "player.h"

extern unsigned char D_58145A, D_58145C;
extern Player *D_7511C, *D_75120;
extern int D_11F760[][2];
extern int D_5819F8;
extern void clear_text_layer(void);
extern void draw_picture(int, short, short, short);
extern void erase_picture(int, short, short, short);

/* The result of the survival mode: how many opponents were beaten, and BEST RECORD ! */
void draw_survival_result(void)
{
    unsigned char n = D_58145C - 1;
    unsigned char a = n / 10;
    unsigned char b = n % 10;
    Player *p = D_7511C;

    clear_text_layer();
    draw_picture(0x101, 0xD, 4, 0);
    draw_picture(0x102, 0x12, 0x19, 0);
    draw_picture(0xF6, 3, 0x25, 0);
    if (a != 0)
        draw_picture(a + 0xF7, 0x1A, 0x1E, 0);
    draw_picture(b + 0xF7, 0x1F, 0x1E, 0);
    if (D_58145A == 2)
        p = D_75120;
    if (D_11F760[p->chara][0] < n) {
        if ((D_5819F8 & 0x1F) <= 0x18)
            draw_picture(0xF5, 0xD, 0x2A, 0);
        else
            erase_picture(0xF5, 0xD, 0x2A, 0);
    }
}
