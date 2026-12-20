/* FUNC 0x4804C 0x4C */
typedef struct {
    float m[4][3];              /* rotation rows, then the translation row (0x24) */
} Mtx;

typedef struct {
    char pad0[0xDFC];
    float dx, dy, dz;           /* 0xDFC */
    char pad1[0x6338 - 0xE08];
    Mtx bone[28];               /* 0x6338, also passed to transform_32_points by F_48118 */
} Obj;

/* Moves all 28 matrices by (dx, dy, dz). The record pointer steps by 0x30;
   loop.c keeps one register at the z of the translation row. */
void F_4804C(Obj *o)
{
    float dx = o->dx, dy = o->dy, dz = o->dz;
    Mtx *p = o->bone;
    int i;

    for (i = 0; i < 28; i++, p++) {
        p->m[3][0] += dx;
        p->m[3][1] += dy;
        p->m[3][2] += dz;
    }
}
