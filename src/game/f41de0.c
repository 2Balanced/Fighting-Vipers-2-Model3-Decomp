/* FUNC 0x41DE0 0x48 */
typedef struct {
    char pad[0x6078];
    signed char b;                          /* 0x6078 */
    char pad2[0x607C - 0x6079];
    unsigned char c;                        /* 0x607C */
    unsigned char d;                        /* 0x607D */
} Globals;
register Globals *g asm("r14");

void F_41DE0(int a, int b, char **p)
{
    char *q = *p;

    g->b = q[3];
    if (g->b > 4)
        g->b = 0;
    if (g->b != 0) {
        g->d = 0;
        g->c = 0;
    }
    q += 4;
    *p = q;
}
