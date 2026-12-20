/* FUNC 0x32E30 0x38 */
extern int D_30A00C[];
extern unsigned int D_580C88;

/* Notes the table of the levels of detail (D_30A00C). */
void database_read_lods(int *src, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        D_30A00C[i] = src[i];
    D_580C88 = n;
}
