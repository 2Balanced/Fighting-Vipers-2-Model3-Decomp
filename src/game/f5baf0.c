/* FUNC 0x5BAF0 0xBC */
/* DATA 0x279638 */
extern unsigned int D_58FD54;
extern void F_3BA30(int, short, short, short);

unsigned char D_279638[2] = {0};

void F_5BAF0(unsigned char c)
{
    short b[2][2] = {{5, 9}, {0x35, 9}};
    unsigned short a[2] = {0x5f, 0x60};

    if ((D_58FD54 & 7) == 0)
        D_279638[c]++;
    F_3BA30(a[D_279638[c] & 1], b[c][0], b[c][1], 0);
}
