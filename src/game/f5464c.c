/* FUNC 0x5464C 0x70 */
/* DATA 0x274EAC */
#include "skeleton.h"

extern void mirror_middle(char *, char *);
extern void mirror_swap_places(char *, char *, unsigned char);
extern int D_274FD4;

int D_274EAC[] = {1, 0, 2, 1};
int D_274EBC[] = {1, 0, 1, 0, 0, 0, 0};

/* Turns the bones of the weapon into their mirror image. */
void weapon_mirror(Node *o)
{
    mirror_middle(((char *)&o->xang), D_274EAC);
    mirror_middle(((char *)&o[1].xang), D_274EBC);
    mirror_swap_places(((char *)&o->pos), ((char *)&o->pos), D_274FD4);
}
