/* FUNC 0x399E0 0x7C */
typedef struct {
    char pad0[0x4];
    int next;                   /* 0x4 */
    char pad8[0x26 - 0x8];
    unsigned short limit;       /* 0x26 */
    char pad28[0x2B - 0x28];
    unsigned char b2b;          /* 0x2B */
    unsigned char b2c;          /* 0x2C */
    unsigned char b2d;          /* 0x2D */
} Obj;

extern Obj *D_79F58[];

/* For the entry idx of D_79F58 (none at -1): unless b2c + b2d has reached
   the limit of the entry it points on to (next, or itself), counts b2d up
   to b2b - 1 and then b2c. The arm after the branch (bge) is the if's own
   body: the condition is the branch's opposite, as written here. */
void F_399E0(int idx)
{
    Obj *p, *q;
    int b2d, b2c;

    if (idx == -1)
        return;
    p = D_79F58[idx];
    if (p->next != 0)
        q = D_79F58[p->next];
    else
        q = p;
    b2d = p->b2d;
    b2c = p->b2c;
    if (b2c + (unsigned char)b2d >= q->limit - 1)
        return;
    if ((unsigned char)b2d < p->b2b - 1)
        p->b2d = b2d + 1;
    else
        p->b2c = b2c + 1;
}
