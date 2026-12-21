/* FUNC 0x5464C 0x70 */
/* DATA 0x274EAC */
#include "skeleton.h"

extern void mirror_middle(char *, char *);
extern void mirror_swap_places(char *, char *, unsigned char);
extern int mirror_weapon_signs;

int weapon_mirror_0[] = {1, 0, 2, 1};
int weapon_mirror_1[] = {1, 0, 1, 0, 0, 0, 0};

/* Turns the bones of the weapon into their mirror image. */
void weapon_mirror(Node *o)
{
    mirror_middle(((char *)&o->xang), weapon_mirror_0);
    mirror_middle(((char *)&o[1].xang), weapon_mirror_1);
    mirror_swap_places(((char *)&o->pos), ((char *)&o->pos), mirror_weapon_signs);
}
