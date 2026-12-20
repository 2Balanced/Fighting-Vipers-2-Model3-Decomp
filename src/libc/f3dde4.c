/* FUNC 0x3DDE4 0x30 */
/* The first byte c among n bytes, or 0. */
char *memchr(char *s, unsigned char c, int n)
{
    if (n == 0)
        return 0;
    do {
        if (*s == c)
            return s;
        s++;
    } while (--n != 0);
    return 0;
}
