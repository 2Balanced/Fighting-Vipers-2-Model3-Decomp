/* FUNC 0x394A8 0x54 */
typedef struct {
    char pad[0xC];
    int (*fn)();          /* 0xC */
} Obj;

extern int F_3A100(void);
extern int F_3A14C(void);
extern Obj *D_79F58[];

void F_394A8(void)
{
    int i = F_3A100();
    Obj *o;

    if (i == -1)
        i = F_3A14C();
    o = D_79F58[i];
    if (o->fn)
        o->fn(o);
}
