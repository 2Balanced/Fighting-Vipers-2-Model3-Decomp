/* FUNC 0x5AA58 0x27C */
extern unsigned char D_58145A, D_58145F, D_58145C;
extern int D_581410, D_581414;
extern void F_3C164(short, short, short, short);
extern void F_3BA30(int, int, int, int);

void F_5AA58(void)
{
    unsigned short t, min, sec, frac, hi, lo;
    int n;

    if (D_58145A == 3 || D_58145F != 0 || D_58145C == 8)
        return;
    n = (D_581410 + D_581414) / 64;
    if (n >= 0x176F)
        n = 0x176F;
    t = n;
    min = t / 60;
    sec = t % 60;
    frac = (D_581410 + D_581414) & 0x3F;
    if (D_581410 + D_581414 > 0x5DBFE)
        frac = 99;
    else
        frac = frac * 100 / 64;
    if (min != 0) {
        if (min < 10)
            F_3C164(min % 10, 0x2C, 0x2C, 0);
        else {
            hi = min / 10;
            lo = min % 10;
            F_3C164(hi, 0x29, 0x2C, 0);
            F_3C164(lo, 0x2C, 0x2C, 0);
        }
        F_3BA30(0x43, 0x2F, 0x2C, 0);
        hi = sec / 10;
        lo = sec % 10;
        F_3C164(hi, 0x30, 0x2C, 0);
        F_3C164(lo, 0x33, 0x2C, 0);
        F_3BA30(0x44, 0x36, 0x2C, 0);
    } else if (sec != 0) {
        if (sec < 10)
            F_3C164(sec % 10, 0x33, 0x2C, 0);
        else {
            hi = sec / 10;
            lo = sec % 10;
            F_3C164(hi, 0x30, 0x2C, 0);
            F_3C164(lo, 0x33, 0x2C, 0);
        }
        F_3BA30(0x44, 0x36, 0x2C, 0);
    }
    if (D_581410 + D_581414 != 0) {
        hi = frac / 10;
        lo = frac % 10;
        F_3C164(hi, 0x37, 0x2C, 0);
        F_3C164(lo, 0x3A, 0x2C, 0);
    }
}
