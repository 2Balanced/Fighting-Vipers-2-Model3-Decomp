/* FUNC 0x52A10 0x88 */
/* DATA 0x274D9C */
#include "player.h"
#include "skeleton.h"

extern Player *player_works[];
extern Object *moving_objects[];
extern int moving_object_nodes[];
extern void fade_settings_init(void);

extern char player_nodes_1[];
extern char player_nodes_2[];
extern char weapon_nodes_1[];
extern char weapon_nodes_2[];

void *player_node_lists[] = {player_nodes_1, player_nodes_2};
void *weapon_node_lists[] = {weapon_nodes_1, weapon_nodes_2};

/* Tells both fighters and the eight moving objects where their skeletons are. */
void skeletons_set_tables(void)
{
    int i;
    Player *o;

    for (i = 0; i < 2; i++) {
        o = player_works[i];
        o->nodes = player_node_lists[i];
        o->weapon_nodes = weapon_node_lists[i];
    }
    for (i = 0; i < 8; i++)
        moving_objects[i]->nodes = moving_object_nodes[i];
    fade_settings_init();
}
