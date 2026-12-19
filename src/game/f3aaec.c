/* FUNC 0x3AAEC 0x80 */
void F_3AAEC(char *p, int *q, unsigned int type, float f)
{
    if (type >= 0x20) {
        type -= 0x20;
        p += *q;
    } else if (type >= 0x10) {
        type -= 0x10;
        p += (int)q;
    }
    switch (type) {
    case 0:
    case 1:
    case 2:
    case 5:
        break;
    case 3:
        *(float *)p = f;
        break;
    case 4:
        *(double *)p = f;
        break;
    }
}
