/* FUNC 0x3DD2C 0x30 */
/* The length of a text: strlen under a name of its own. */
int str_length(const char *s)
{
    int n = 0;

    while (*s++)
        n++;
    return n;
}
