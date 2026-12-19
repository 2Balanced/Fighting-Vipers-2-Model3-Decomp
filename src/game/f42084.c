/* FUNC 0x42084 0x2C */
typedef struct {
    char pad[0x70];
    unsigned int flags;   /* 0x70 */
} G;

register G *g asm("r14");

void F_42084(int a, int b, char **p)
{
    char *s = *p;

    g->flags |= 1 << (0x1F - s[3]);
    *p = s + 4;
}
