/* FUNC 0x3A904 0x48 */
extern int value_get_int(char *, int *, unsigned int);

/* Bit number bit (0 is the highest) of the value at p. */
int value_get_bit(char *p, int *q, unsigned int type, unsigned int bit)
{
    return (value_get_int(p, q, type) >> (31 - bit)) & 1;
}
