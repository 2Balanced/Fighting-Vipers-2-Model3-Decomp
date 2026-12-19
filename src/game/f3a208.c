/* FUNC 0x3A208 0x80 */
typedef struct {
    char pad[4];
    int field4;
    char pad2[0x1E];
    unsigned short field26;
} Obj;

extern void F_3AB6C(Obj *, int, void *);
extern void F_3A288(Obj *, int);
extern void F_3ADF8(Obj *, int);
extern Obj *D_79F58[];
extern int D_274364;

void F_3A208(Obj *o)
{
    Obj *p;

    F_3AB6C(o, 0, &D_274364);
    F_3A288(o, 0);
    if (o->field4)
        p = D_79F58[o->field4];
    else
        p = o;
    if (p->field26)
        F_3ADF8(o, 0);
}
