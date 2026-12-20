/* FUNC 0x7111C 0xB4 */
extern unsigned char random_hash(void);
extern void F_71098(void);
extern unsigned char D_4836FF[];

signed char F_7111C(void)
{
    unsigned char i;
    unsigned int n;

    i = random_hash() % 27;
    n = 0;
    while (1) {
        if (D_4836FF[i] == 0)
            break;
        n++;
        i++;
        if (i > 26)
            i = 0;
        if (n > 26)
            F_71098();
    }
    D_4836FF[i] = 1;
    return i;
}
