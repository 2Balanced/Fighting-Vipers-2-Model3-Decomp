/* FUNC 0x3AD54 0x40 */
/* Appends src to the end of dst, copying at most n + 1 characters and stopping after src's
   terminator; returns dst. Nothing calls it. Written with gotos: every other loop form gets its test
   copied to the bottom. */
char *str_nappend(char *dst, char *src, unsigned int n)
{
    unsigned int i = 0, j = 0;
    char c;

top:
    if (dst[i] != 0) {
        i++;
        goto top;
    }
copy:
    if (j > n)
        return dst;
    c = src[j];
    dst[i] = c;
    if (c == 0)
        return dst;
    i++;
    j++;
    goto copy;
}
