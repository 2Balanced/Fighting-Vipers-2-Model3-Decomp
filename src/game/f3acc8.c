/* FUNC 0x3ACC8 0x44 */
/* Fills a text up with spaces to n characters. The end is put one further on, so character n stays as
   it was. */
void str_pad(char *s, unsigned int n)
{
    unsigned int i;

    for (i = 0; s[i]; i++)
        ;
    for (; i < n; i++)
        s[i] = 0x20;
    s[n + 1] = 0;
}
