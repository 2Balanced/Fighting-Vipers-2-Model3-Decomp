/* FUNC 0x56F1C 0x30 */
#include "player.h"
#include "trail.h"

register Player *g asm("r14");
extern Trail trail_records[][11];

/* Ends all trails of a fighter. */
void player_clear_trails(void)
{
    int idx = g->no;
    int i;

    for (i = 10; i >= 0; i--)
        trail_records[idx][i].on = 0;
}
