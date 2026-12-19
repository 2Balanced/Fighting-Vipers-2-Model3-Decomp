/* FUNC 0x3DDE4 0x30 */
char *F_3DDE4(char *s, unsigned char c, int n)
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
