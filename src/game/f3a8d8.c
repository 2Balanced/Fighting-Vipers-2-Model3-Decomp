/* FUNC 0x3A8D8 0x2C */
/* Makes p a text of n spaces. */
void str_fill_spaces(char *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        p[i] = 0x20;
    p[i] = 0;
}
