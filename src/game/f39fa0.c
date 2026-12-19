/* FUNC 0x39FA0 0x90 */
typedef struct Obj {
    char pad0[0x14];
    struct Obj *(*fn)();           /* 0x14 */
    char pad1[0x2E - 0x18];
    unsigned char b2e;             /* 0x2E */
    unsigned char b2f;             /* 0x2F */
} Obj;

extern int F_3A100(void);
extern void F_3B498(void);
extern int F_3A14C(Obj *);
extern Obj *D_79F58[];

void F_39FA0(void)
{
    int i;
    Obj *o;

    i = F_3A100();
    if (i != 0) {
        F_3B498();
        o = D_79F58[i];
        o->b2e = 0;
        o->b2f = 0;
        if (o->fn)
            o = o->fn(o);
        i = F_3A14C(o);
        if (i != -1)
        {
            o = D_79F58[i];
            o->b2e = 2;
        }
    }
}
