/* FUNC 0x3979C 0xD4 */
typedef struct {
    char pad0[8];
    void (*fn)();              /* 0x8 */
    char pad1[0x22];
    unsigned char b2E;         /* 0x2E */
    unsigned char b2F;         /* 0x2F */
} Obj;

extern int F_3A0AC(void);
extern int F_3A14C(void);
extern Obj *D_79F58[];

void F_3979C(int a, int idx)
{
    Obj *p, *q;

    if (F_3A0AC() == 0) {
        p = D_79F58[idx];
        p->b2E = 2;
        p->b2F = 1;
    } else {
        if (a == -1)
            a = F_3A14C();
        p = D_79F58[idx];
        q = D_79F58[a];
        if (p->b2E != 0)
            q->b2F = p->b2F;
        q->b2E = 1;
        p->b2E = 2;
        p->b2F = F_3A0AC();
    }
    if (p->fn)
        p->fn(p);
}
