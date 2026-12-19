/* FUNC 0x71070 0x28 */
typedef struct {
    char pad0[0xB8];
    signed char counter;    /* 0xB8 */
} Obj;

void F_71070(Obj *o)
{
    signed char v = o->counter + 1;

    if (v >= 15)            /* the compiler turns this into v &= -(v < 15) */
        v = 0;
    o->counter = v;
}
