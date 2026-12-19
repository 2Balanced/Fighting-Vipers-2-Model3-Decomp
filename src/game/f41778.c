/* FUNC 0x41778 0x1C */
typedef struct {
    char pad[0x6C];
    unsigned int flags;   /* 0x6C */
} Globals;

register Globals *g asm("r14");

void F_41778(int a, int b, int *p)
{
    int v = *p;

    g->flags ^= 0x400;
    *p = v + 4;
}
