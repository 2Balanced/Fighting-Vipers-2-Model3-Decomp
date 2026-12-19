/* FUNC 0x4DDB4 0x28 */
typedef struct {
    char pad0[0x5E];
    short f5e;              /* 0x5E */
} Globals;

register Globals *g asm("r14");

int F_4DDB4(short a, short b)
{
    int v = g->f5e;         /* int, not short: a short local makes it branch-free */

    return v > a && v < b;
}
