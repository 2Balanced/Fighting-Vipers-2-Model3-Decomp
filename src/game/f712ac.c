/* FUNC 0x712AC 0x54 */
typedef struct {
    char pad[0xB8];
    union {
        int w;
        struct { unsigned char lo, hi; } b;
    } t;   /* 0xB8 */
} Obj;

extern unsigned char D_58145A;
extern Obj *D_7511C, *D_75120;

void F_712AC(void)
{
    Obj *p, *q;

    p = D_7511C;
    q = D_75120;
    if (D_58145A == 2) {
        p = q;
        q = D_7511C;
    }
    q->t.b.hi = 0;
    if ((p->t.w & 0xFFFF0000) == (q->t.w & 0xFFFF0000))
        q->t.b.hi = 1;
}
