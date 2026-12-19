/* FUNC 0x3A904 0x48 */
extern int F_3A94C(char *, int *, unsigned int);

int F_3A904(char *p, int *q, unsigned int type, unsigned int bit)
{
    return (F_3A94C(p, q, type) >> (31 - bit)) & 1;
}
