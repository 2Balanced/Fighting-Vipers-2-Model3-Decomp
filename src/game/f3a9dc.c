/* FUNC 0x3A9DC 0x8C */
/* RODATA 0xA118C */
float F_3A9DC(char *p, int *q, unsigned int type)
{
    float v = 0;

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
        break;
    case 3:
        v = *(float *)p;
        break;
    case 4:
        v = *(double *)p;
        break;
    case 5:
        break;
    }
    return v;
}
