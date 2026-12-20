/* FUNC 0x73654 0x90 */
/* RODATA 0xB4288 */
#include "player.h"
#include "scene.h"

extern void start_move(unsigned short);
extern void motion_unpack(unsigned short);
extern void weapon_unpack_motion(void);
extern void player_run_motion(void);
extern void player_make_pose(void);

/* Film: the motion of the fighter in this scene. */
void demo_set_motion(Scene *a, Player *b)
{
    if (a->end == -1)
        return;
    b->mot_num = a->motion;
    b->motd_leng = a->frames;
    b->mot_coma = 1;
    b->mot_comaf = 1.0f;
    start_move(a->motion);
    motion_unpack(a->motion);
    if (b->weapon_flag & 0x20)
        weapon_unpack_motion();
    player_run_motion();
    player_make_pose();
}
