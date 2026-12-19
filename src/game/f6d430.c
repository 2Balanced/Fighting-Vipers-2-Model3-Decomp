/* FUNC 0x6D430 0x64 */
extern signed char D_120557;

signed char F_6D430(signed char x)
{
    signed char v = D_120557;

    if (x != 0) {
        v++;
        if (v >= 4)
            v = 0;
    } else {
        v--;
        if (v < 0)
            v = 3;
    }
    D_120557 = v;
    return x;
}
