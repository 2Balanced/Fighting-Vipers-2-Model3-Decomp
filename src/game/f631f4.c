/* FUNC 0x631F4 0x34 */
extern int F_62F50(int, int);

void F_631F4(unsigned int x)
{
    if (x & 0x20000000) {
        if (!(x & 0x10000000))
            F_62F50(x, 4);
    }
}
