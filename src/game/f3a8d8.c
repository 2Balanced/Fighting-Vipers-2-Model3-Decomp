/* FUNC 0x3A8D8 0x2C */
void F_3A8D8(char *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        p[i] = 0x20;
    p[i] = 0;
}
