/* FUNC 0x45D6C 0x134 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x6C - 4];
    int w6C;                       /* 0x6C */
    char pad70[0x1A75 - 0x70];
    unsigned char b1A75;           /* 0x1A75 */
} Player;

int F_45D6C(Player *p, Player *q)
{
    int t = q->b1A75;
    int f = p->w6C;
    int w = p->w0;
    int b = f & 0x800000;
    int c = f & 0x10000000;

    if (t == 0 && c) {
        if (!b && !(f & 0x20000000))
            return -1;
    }
    if (t == 7 && c) {
        if (!b)
            return -1;
    }
    if (t == 8 && c) {
        if (f & 0x8080000)
            return -1;
        if (!b)
            return -1;
    }
    if (t == 9 && c) {
        if (f & 0x8000000)
            return -1;
        if (f & 0x80000)
            return -1;
        if (!c)
            return -1;
    }
    if (f & 0x18000) {
        if (t != 4 && t != 9)
            return -1;
    }
    if ((w & 0x20000000) && !(f & 0x20000)) {
        if (t == 2 || t == 6 || t == 5) {
            if (f & 0x8080000)
                return -1;
        }
    }
    return 0;
}
