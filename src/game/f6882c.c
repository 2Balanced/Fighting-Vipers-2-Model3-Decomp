/* FUNC 0x6882C 0xA0 */
#include "player.h"

extern void armor_hide_pieces(void);
extern void armor_clear_pieces(signed char, char *, void *);
extern void *armor_starts[];
extern int main_mode_mask;

register Player *g asm("r14");

/* Clears the pieces of the halves that are still worn: the replay begins. */
void armor_reset_pieces(void)
{
    int m;
    char *p;
    void *q;

    if (main_mode_mask & 0x40000) {
        armor_hide_pieces();
        return;
    }
    p = ((char *)g->pieces);
    q = armor_starts[g->chara];
    if (g->armor_flag & 4) {
        if (g->armor_flag & 8)
            return;
        m = 0xa;
        q += 0x38;
        p += 0x460;
    } else {
        m = 0x18;
        if (g->armor_flag & 8)
            m = 0xe;
    }
    armor_clear_pieces(m, p, q);
}
