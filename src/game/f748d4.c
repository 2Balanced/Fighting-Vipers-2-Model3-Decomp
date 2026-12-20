/* FUNC 0x748D4 0xC0 */
extern void billboard_write(int);

/* Shows the number of wins of a side. */
void billboard_show_wins(int a, int b)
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
    billboard_write(c);
    billboard_write(d);
}
