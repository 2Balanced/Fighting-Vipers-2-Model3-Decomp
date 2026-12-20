/* FUNC 0x507F0 0x78 */
/* RODATA 0xA2378 */
#include "player.h"
#include "skeleton.h"

register Player *g asm("r14");
extern void start_move(unsigned short);
extern void motion_unpack(unsigned short);
extern void weapon_unpack_motion(void);
extern void player_run_motion(void);
extern void player_make_pose(void);

/* Starts the motion that the window MOT_TEST asks for. */
void mot_test_start(MotionTest *arg)
{
    arg->last = arg->length;
    g->mot_num = arg->motion;
    g->motd_leng = arg->last;
    arg->frame = 1.0f;
    g->mot_comaf = 1.0f;
    g->mot_coma = 1;
    start_move(g->mot_num);
    motion_unpack(g->mot_num);
    if (g->weapon_flag & 0x20)
        weapon_unpack_motion();
    player_run_motion();
    player_make_pose();
}
