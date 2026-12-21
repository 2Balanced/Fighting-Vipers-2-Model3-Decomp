/* FUNC 0x693E8 0x18C */
#include "player.h"

typedef struct {
    short *models1;                     /* 0x0 one for each frame */
    short *models2;                     /* 0x4 the same for the other side */
} Burst;

register Player *g asm("r14");

extern unsigned char round_end, sko_state;
extern int debug_switches;
extern Burst *armor_bursts[];
extern void mtx_push(void), mtx_pop(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_y_back(int), pmg_draw_model(int);

/* The flash where the armour comes off. */
void armor_draw_burst(void)
{
    float x, y, z;
    short a, b, id;
    short n;
    signed char i;

    if (round_end == 3 && sko_state > 3)
        return;
    if (g->burst == 0)
        return;
    i = g->burst_frame;
    a = armor_bursts[g->no]->models1[i];
    b = armor_bursts[g->no]->models2[i];
    x = g->burst_pos.x;
    y = g->burst_pos.y;
    z = g->burst_pos.z;
    mtx_push();
    mtx_translate(x, y, z);
    n = 2;
    while ((unsigned int)n-- > 0) {
        if (n & 1)
            id = a;
        else
            id = b;
        mtx_push();
        mtx_rot_y_back(n * 0x7FF8);
        pmg_draw_model(id);
        mtx_pop();
    }
    mtx_pop();
    if (!(debug_switches & 0x4000000) && (g->flag & 0x10000)) {
        i++;
        if (i > 0x3F) {
            g->burst_frame = 0;
            g->burst = 0;
        } else {
            if (g->chara != 9) {
                if (i <= 0x1F)
                    i++;
            }
            g->burst_frame = i;
        }
    }
}
