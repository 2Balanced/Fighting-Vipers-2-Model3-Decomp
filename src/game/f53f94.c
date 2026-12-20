/* FUNC 0x53F94 0x130 */
#include "skeleton.h"

extern unsigned short *D_580CFC;
extern void curve_unpack(int *, Key **, int);

/* Goes through the bones and unpacks the six curves of each that has any. */
void motion_unpack_bones(int base, int n, Node *p)
{
    int i, f;

    for (i = 0; i < n; i++, p++) {
        if (*D_580CFC == i + base) {
            f = D_580CFC[1];
            D_580CFC += 2;
            curve_unpack(&p->nKeys[0], &p->keys[0], f & 0x100);
            curve_unpack(&p->nKeys[1], &p->keys[1], f & 0x80);
            curve_unpack(&p->nKeys[2], &p->keys[2], f & 0x40);
            curve_unpack(&p->nKeys[3], &p->keys[3], f & 0x20);
            curve_unpack(&p->nKeys[4], &p->keys[4], f & 0x10);
            curve_unpack(&p->nKeys[5], &p->keys[5], f & 8);
        } else {
            p->keys[0] = 0;
            p->keys[1] = 0;
            p->keys[2] = 0;
            p->keys[3] = 0;
            p->keys[4] = 0;
            p->keys[5] = 0;
        }
    }
}
