/* FUNC 0x748D4 0xC0 */
extern void F_74750(int);

void F_748D4(int a, int b)
{
    int c, d;

    b %= 100;
    c = b % 10;
    d = (b - c) / 10;
    if (a == 0) {
        if (d == 0)
            d = 0x3f;
        else
            d += 0x20;
    } else {
        c += 0x40;
        if (d == 0)
            d = 0x7f;
        else
            d += 0x60;
    }
    F_74750(c);
    F_74750(d);
}
