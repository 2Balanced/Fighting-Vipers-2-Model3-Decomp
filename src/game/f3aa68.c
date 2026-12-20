/* FUNC 0x3AA68 0x84 */
/* Writes the number at p, which is meant as in value_get_int. */
void value_set_int(char *p, int *q, unsigned int type, int val)
{
    if (type >= 0x20) {
        type -= 0x20;
        p += *q;
    } else if (type >= 0x10) {
        type -= 0x10;
        p += (int)q;
    }
    switch (type) {
    case 0: *(signed char *)p = val; break;
    case 1: *(short *)p = val; break;
    case 2: *(int *)p = val; break;
    case 3: break;
    case 4: break;
    case 5: break;
    }
}
