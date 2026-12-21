/* FUNC 0x448FC 0x80 */
/* DATA 0x2748A0 */
#include "player.h"

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void trail_start(unsigned char, int, char *, char *);
extern unsigned char zanzou_unit;
extern short zanzou_end;
extern char zanzou_leaf_x[];
extern int player0_ptr;
extern int player1_ptr;

int zanzou_root_x[] = {0};

/* The entry zanzou_debug of the debug windows: starts a trail. */
void zanzou_debug(void)
{
    Player *save_g;
    Player *save_g2;

    save_g = g;
    g = (Player *)player0_ptr;
    save_g2 = g2;
    g2 = (Player *)player1_ptr;

    trail_start(zanzou_unit, zanzou_end, zanzou_root_x, zanzou_leaf_x);

    g = save_g;
    g2 = save_g2;
}
