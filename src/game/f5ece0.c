/* FUNC 0x5ECE0 0x118 */
#include "camera.h"
#include "player.h"
#include "task.h"

register Entry *cur asm("r12");

extern Entry *D_75108;
extern Entry *D_7510C;
extern Player *D_7511C, *D_75120;
extern Camera *D_7515C;
extern unsigned char D_581457, D_58145A, D_58145C, D_58145F;
extern unsigned char D_58FDAA, D_58FDB0;
extern int D_58FD54;
extern void entry_step(void), entry_init(void);

/* Only 64 frames of victory if the computer wins the bonus stage. */
void shorten_lost_bonus(void)
{
    if (D_58145C == 8 && D_58145F == 0 && D_58145A != 3) {
        if (D_58145A == 1) {
            if (D_581457 == 1)
                D_58FD54 = 0x40;
        } else {
            if (D_581457 == 0)
                D_58FD54 = 0x40;
        }
    }
}

/* The tasks "entry1" and "entry2", first call: a player chooses a fighter. */
void entry_task(void)
{
    D_58FDAA = 0;
    if (D_75108->flag & 7)
        D_58FDAA = 1;
    if (D_7510C->flag & 7)
        D_58FDAA |= 2;
    D_7515C->cam_mode = 0;
    if (cur->no == 0)
        D_7511C->pose_no = 0;
    else
        D_75120->pose_no = 0;
    cur->routine = entry_step;
    D_58FDB0 = 1;
    entry_init();
}
