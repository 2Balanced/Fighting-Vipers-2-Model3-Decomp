/* FUNC 0x32E68 0xF8 */
extern int D_798000[];
extern void F_333F4(int *, int *, unsigned int);

void F_32E68(int *dst, int *src, unsigned int count)
{
    int *p = src;
    unsigned int i;

    while (count > 0x10000) {
        for (i = 0; i < 0x10000; i++)
            D_798000[i] = *p++;
        F_333F4(dst, D_798000, 0x10000);
        count -= 0x10000;
        dst += 0x10000;
    }
    for (i = 0; i < count; i++)
        D_798000[i] = *p++;
    F_333F4(dst, D_798000, count);
}
