/* FUNC 0x5CDC4 0x15C */
#include "player.h"

extern unsigned char who_plays, match_no;
extern Player *player0_ptr, *player1_ptr;
extern int survival_records[][2];
extern int vblank_count;
extern void clear_text_layer(void);
extern void draw_picture(int, short, short, short);
extern void erase_picture(int, short, short, short);

/* The result of the survival mode: how many opponents were beaten, and BEST RECORD ! */
void draw_survival_result(void)
{
    unsigned char n = match_no - 1;
    unsigned char a = n / 10;
    unsigned char b = n % 10;
    Player *p = player0_ptr;

    clear_text_layer();
    draw_picture(0x101, 0xD, 4, 0);
    draw_picture(0x102, 0x12, 0x19, 0);
    draw_picture(0xF6, 3, 0x25, 0);
    if (a != 0)
        draw_picture(a + 0xF7, 0x1A, 0x1E, 0);
    draw_picture(b + 0xF7, 0x1F, 0x1E, 0);
    if (who_plays == 2)
        p = player1_ptr;
    if (survival_records[p->chara][0] < n) {
        if ((vblank_count & 0x1F) <= 0x18)
            draw_picture(0xF5, 0xD, 0x2A, 0);
        else
            erase_picture(0xF5, 0xD, 0x2A, 0);
    }
}
