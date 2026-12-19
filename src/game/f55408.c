/* FUNC 0x55408 0x80 */
typedef struct {
    char pad0[0x1D44];
    short a;                                   /* 0x1D44 */
    char pad1[0x1E8C - 0x1D46];
    short b;                                   /* 0x1E8C */
    char pad2[0x2308 - 0x1E8E];
    short c;                                   /* 0x2308 */
    char pad3[0x2450 - 0x230A];
    short d;                                   /* 0x2450 */
} Obj;

extern short F_55488(short);

void F_55408(Obj *o)
{
    short t;

    t = F_55488(o->d);
    o->d -= t;
    o->c += t;
    t = F_55488(o->b);
    o->b -= t;
    o->a += t;
}
