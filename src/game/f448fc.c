/* FUNC 0x448FC 0x80 */
/* DATA 0x2748A0 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void trail_start(unsigned char, int, char *, char *);
extern unsigned char zanzou_unit;
extern short zanzou_end;
extern char D_2748AC[];
extern int D_7511C;
extern int D_75120;

int D_2748A0[] = {0};

/* The entry zanzou_debug of the debug windows: starts a trail. */
void zanzou_debug(void)
{
    Player *save_g;
    Player *save_g2;

    save_g = g;
    g = (Player *)D_7511C;
    save_g2 = g2;
    g2 = (Player *)D_75120;

    trail_start(zanzou_unit, zanzou_end, D_2748A0, D_2748AC);

    g = save_g;
    g2 = save_g2;
}
