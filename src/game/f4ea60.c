/* FUNC 0x4EA60 0x44 */
typedef struct { char pad[0xAC]; short fac; } G;
register G *g asm("r14");
int F_4EA60(int a, int b)
{
    if (b & 0x810000)
        return a;
    if (b & 0x8000)
        return a | 0x1000000;
    if (b & 0x80000)
        return a;
    if (!(b & 0x20000))
        return a;
    if (!(b & 0x8000000))
        return a | 0x1000000;
    if (g->fac == 0)
        return a | 0x1000000;
    return a;
}
