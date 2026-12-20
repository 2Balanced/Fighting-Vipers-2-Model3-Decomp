/* FUNC 0x4F034 0x44 */
/* DATA 0x2749E4 */
typedef struct { char pad[0xE20]; float f[16]; } G;
register G *g asm("r14");

/* Which of the four sides of the ring lies in a direction, by the upper four bits of the angle; -1
   between two sides. */
signed char D_2749E4[] = {0, -1, -1, 1, 1, -1, -1, 2, 2, -1, -1, 3, 3, -1, -1, 0};

int F_4F034(int a, signed char *out, int b, int c, unsigned int d, float f)
{
    int v;

    v = (d >> 12) & 0xF;
    v = D_2749E4[v];
    if (v == -1)
        return b;
    *out = v;
    if (g->f[v] < f)
        b |= c;
    return b;
}
