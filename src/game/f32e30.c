/* FUNC 0x32E30 0x38 */
extern int D_30A00C[];
extern unsigned int D_580C88;

void F_32E30(int *src, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        D_30A00C[i] = src[i];
    D_580C88 = n;
}
