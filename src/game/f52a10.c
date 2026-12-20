/* FUNC 0x52A10 0x88 */
/* DATA 0x274D9C */
#include "player.h"
#include "skeleton.h"

extern Player *D_274D94[];
extern Object *D_274DB4[];
extern int D_274DD4[];
extern void fade_settings_init(void);

extern char D_334EBC[];
extern char D_329E60[];
extern char D_329D18[];
extern char D_3281EC[];

void *D_274D9C[] = {D_334EBC, D_329E60};
void *D_274DA4[] = {D_329D18, D_3281EC};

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
