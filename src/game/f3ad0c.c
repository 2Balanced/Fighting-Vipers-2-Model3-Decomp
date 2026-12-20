/* FUNC 0x3AD0C 0x48 */
/* Copies src over dst from dst's first space or terminator on, at most
   n + 1 characters, stopping before src's terminator (none is written);
   returns dst. Written with gotos, like str_nappend after it. */
char *str_put_at_space(char *dst, char *src, unsigned int n)
{
    unsigned int i = 0, j = 0;
    char c;

top:
    c = dst[i];
    if (c == ' ')
        goto copy;
    if (c == 0)
        goto copy;
    i++;
    goto top;
copy:
    if (j > n)
        return dst;
    c = src[j];
    if (c == 0)
        return dst;
    dst[i] = c;
    i++;
    j++;
    goto copy;
}
