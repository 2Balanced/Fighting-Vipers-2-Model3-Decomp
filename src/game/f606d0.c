/* FUNC 0x606D0 0x80 */
/* RODATA 0xB1720 */
typedef struct {
    int flags;        /* 0x0 */
    char pad1[0x10];
    float f14;        /* 0x14 */
    char pad2[0x90];
    float fa8;        /* 0xa8 */
} Selected;

typedef struct {
    int flags;        /* 0x0 */
    char pad[4];
    signed char idx;  /* 0x8 */
} Current;

register Current *cur asm("r12");
extern Selected *D_7511C, *D_75120;

void F_606D0(void)
{
    Current *o = cur;
    Selected *tbl[4];
    Selected *sel;
    int flags;

    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    sel = tbl[o->idx];
    if (!(sel->flags & 1))
        return;
    flags = o->flags;
    if (!(flags & 0x20))
        return;
    if (sel->f14 <= sel->fa8 + 0.0)
        o->flags = flags | 8;
}
