/* FUNC 0x72328 0x6C */
extern unsigned char F_39EC(unsigned char, int, int);
extern unsigned int D_5813F0;

void F_72328(unsigned char a)
{
    if (F_39EC(a, 0, 1)) {
        if (a == 1)
            D_5813F0 |= 0x20000000;
        else
            D_5813F0 |= 0x10000000;
    }
}
