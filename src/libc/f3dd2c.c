/* FUNC 0x3DD2C 0x30 */
/* strlen */
int F_3DD2C(const char *s)
{
    int n = 0;

    while (*s++)
        n++;
    return n;
}
