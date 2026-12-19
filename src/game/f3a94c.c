/* FUNC 0x3A94C 0x90 */
int F_3A94C(char *p, int *q, unsigned int type)
{
    int v = 0;

    if (type >= 0x20) {
        type -= 0x20;
        p += *q;
    } else if (type >= 0x10) {
        type -= 0x10;
        p += (int)q;
    }
    switch (type) {
    case 0: v = *(signed char *)p; break;
    case 1: v = *(short *)p; break;
    case 2: v = *(int *)p; break;
    case 3: break;
    case 4: break;
    case 5: break;
    }
    return v;
}
