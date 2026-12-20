/* FUNC 0x54544 0x108 */
#include "skeleton.h"

extern int D_274E18[], D_274ED8[], D_274F80[];
extern void mirror_swap_places(float *, float *, unsigned char);
extern void mirror_middle(short *, int *);
extern void mirror_swap_angles(short *, short *, unsigned char);

/* Turns the whole skeleton into its mirror image. */
void skeleton_mirror(Node *n)
{
    int *p;
    int i;

    p = D_274F80;
    for (i = 0; i < 7; i++) {
        mirror_swap_places(((float *)&n[*p++].pos), ((float *)&n[*p++].pos), *p++);
    }
    p = D_274E18;
    for (i = 0; i < 9; i++) {
        mirror_middle(&n[*p++].xang, p);
        p += 3;
    }
    p = D_274ED8;
    for (i = 0; i < 14; i++) {
        mirror_swap_angles(&n[*p++].xang, &n[*p++].xang, *p++);
    }
}
