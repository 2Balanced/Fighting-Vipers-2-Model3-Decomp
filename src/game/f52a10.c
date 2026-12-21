/* FUNC 0x52A10 0x88 */
/* DATA 0x274D9C */
#include "player.h"
#include "skeleton.h"

extern Player *D_274D94[];
extern Object *D_274DB4[];
extern int D_274DD4[];
extern void fade_settings_init(void);

extern char player_nodes_1[];
extern char player_nodes_2[];
extern char weapon_nodes_1[];
extern char weapon_nodes_2[];

void *D_274D9C[] = {player_nodes_1, player_nodes_2};
void *D_274DA4[] = {weapon_nodes_1, weapon_nodes_2};

/* Tells both fighters and the eight moving objects where their skeletons are. */
void skeletons_set_tables(void)
{
    int i;
    Player *o;

    for (i = 0; i < 2; i++) {
        o = D_274D94[i];
        o->nodes = D_274D9C[i];
        o->weapon_nodes = D_274DA4[i];
    }
    for (i = 0; i < 8; i++)
        D_274DB4[i]->nodes = D_274DD4[i];
    fade_settings_init();
}
