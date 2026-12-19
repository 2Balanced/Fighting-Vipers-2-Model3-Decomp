/* FUNC 0x482DC 0xD4 */
typedef struct {
    char pad[0xDBC];
    float *p;
} G;

register G *g14 asm("r14");
register G *g15 asm("r15");

void F_482DC(float *v)
{
    float *p;
    int i;

    p = g14->p;
    for (i = 0; i < 28; i++, p += 3) {
        float a, c, na, nc;

        a = p[0];
        c = p[2];
        na = -a;
        nc = -c;
        if (a > *v) *v = a;
        if (c > *v) *v = c;
        if (na > *v) *v = na;
        if (nc > *v) *v = nc;
    }
    p = g15->p;
    for (i = 0; i < 28; i++, p += 3) {
        float a, c, na, nc;

        a = p[0];
        c = p[2];
        na = -a;
        nc = -c;
        if (a > *v) *v = a;
        if (c > *v) *v = c;
        if (na > *v) *v = na;
        if (nc > *v) *v = nc;
    }
}
