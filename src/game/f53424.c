/* FUNC 0x53424 0x60 */
#include "player.h"

register Player *g asm("r14");

extern int *D_580D10;
extern int D_580CF8;
extern int fade_from_pose(int);
extern void players_stance_names(void);
extern void motion_unpack(unsigned short);
extern void weapon_unpack_motion(void);

/* Gets everything ready for the fighter's new motion: fading over from the last pose, then the
   keys. */
void player_start_motion(void)
{
    g->flag = fade_from_pose(g->flag & ~0x20);
    D_580D10 = &g->keys_used;
    D_580CF8 = (int)g->keys;
    players_stance_names();
    motion_unpack(g->mot_num);
    if (g->weapon_flag & 0x20)
        weapon_unpack_motion();
}
