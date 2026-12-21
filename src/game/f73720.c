/* FUNC 0x73720 0x44 */
#include "camera.h"
#include "cloth.h"
#include "player.h"

register Player *g asm("r14");
register Player *h asm("r15");

extern Camera *camera_ptr;
extern Wind *osage_ptr;
extern unsigned int game_flags;

/* Film: ends; the camera goes back to the fight. osage_ptr->flag is read before the store to
   game_flags: GCC 2.7 assumes a struct field never overlaps a plain global, so it may schedule
   it there. As `*(int *)p` the load would have to wait. */
void demo_end(void)
{
    camera_ptr->cam_mode = 5;
    game_flags &= ~0x20;
    osage_ptr->flag &= ~2;
    g->flag = 0;
    h->flag = 0;
}
