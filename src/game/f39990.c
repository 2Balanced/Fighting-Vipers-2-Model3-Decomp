/* FUNC 0x39990 0x50 */
typedef struct {
    char pad[0x2C];
    unsigned char f2C;   /* 0x2C */
    unsigned char f2D;   /* 0x2D */
} Obj;

extern Obj *D_79F58[];

void F_39990(int idx)
{
    Obj *p;

    if (idx == -1)
        return;
    p = D_79F58[idx];
    if (p->f2C + p->f2D <= 0)
        return;
    if (p->f2D)
        p->f2D--;
    else
        p->f2C--;
}
