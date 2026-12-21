/* FUNC 0x444B4 0x184 */
#include "player.h"

typedef struct {
    unsigned int f0 : 3;
    unsigned int mirror : 1;       /* 0x10000000 */
    unsigned int f4 : 28;
    char pad4[12];
} Cfg;                             /* 0x10 */

register Player *g asm("r14");

extern Chara *chara_records[];
extern unsigned char board_switches;
extern void player_set_hand(Chara *, HandPose *, short *, int *);

/* Puts in the models of both hands. */
void player_set_hands(void)
{
    Chara *e = chara_records[g->chara];
    unsigned int k = (g->armor_flag >> 2) & 1;
    HandPose *a = &g->hands[0];
    HandPose *b = &g->hands[1];
    short **t;

    ((Cfg *)a)->mirror = k;
    ((Cfg *)b)->mirror = k;
    t = e->hands[k];
    if (g->flag & 0x2000000) {
        player_set_hand(e, a, t[1], &g->models[11]);
        player_set_hand(e, b, t[0], &g->models[7]);
        if (board_switches & 0x80) {
            if (g->left_hand >= 0)
                g->models[7] = t[0][g->left_hand];
            if (g->right_hand >= 0)
                g->models[11] = t[1][g->right_hand];
        }
    } else {
        player_set_hand(e, a, t[0], &g->models[7]);
        player_set_hand(e, b, t[1], &g->models[11]);
        if (board_switches & 0x80) {
            if (g->left_hand >= 0)
                g->models[11] = t[1][g->left_hand];
            if (g->right_hand >= 0)
                g->models[7] = t[0][g->right_hand];
        }
    }
}
