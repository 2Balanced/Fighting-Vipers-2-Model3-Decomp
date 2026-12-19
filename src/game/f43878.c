/* FUNC 0x43878 0x20 */
typedef struct {
    char pad[0x1A7D];
    unsigned char b[3];
} G;
register G *g asm("r14");

unsigned char *F_43878(unsigned char *p)
{
    g->b[0] = p[1];
    g->b[1] = p[2];
    g->b[2] = p[3];
    return p + 4;
}
