/* FUNC 0x43A78 0x10 */
typedef struct {
    char pad[0x1A54];
    unsigned short val;
} G;
register G *g asm("r14");

unsigned short *F_43A78(unsigned short *p)
{
    g->val = p[1];
    return p + 2;
}
