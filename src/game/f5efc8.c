/* FUNC 0x5EFC8 0x3C */
typedef struct {
    int state;
    void (*fn)(void);
} Obj;

extern int D_581408;
extern void F_5ED48(void);

int F_5EFC8(int a, Obj *o, int mask)
{
    if (o->state & 6)
        return a;
    if ((a & mask) == 0)
        return a;
    o->fn = F_5ED48;
    o->state = 5;
    D_581408 = 0x524;
    return a & ~mask;
}
