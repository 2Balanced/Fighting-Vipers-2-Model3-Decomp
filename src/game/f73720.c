/* FUNC 0x73720 0x44 */
#include "camera.h"
#include "cloth.h"
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern Camera *D_7515C;
extern Wind *D_75130;
extern unsigned int game_flags;

/* Film: ends; the camera goes back to the fight. D_75130->flag is read before the store to
   game_flags: GCC 2.7 assumes a struct field never overlaps a plain global, so it may schedule
   it there. As `*(int *)p` the load would have to wait. */
void demo_end(void)
{
    D_7515C->cam_mode = 5;
    game_flags &= ~0x20;
    D_75130->flag &= ~2;
    g->flag = 0;
    h->flag = 0;
}
