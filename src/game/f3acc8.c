/* FUNC 0x3ACC8 0x44 */
void F_3ACC8(char *s, unsigned int n)
{
    unsigned int i;

    for (i = 0; s[i]; i++)
        ;
    for (; i < n; i++)
        s[i] = 0x20;
    s[n + 1] = 0;
}
