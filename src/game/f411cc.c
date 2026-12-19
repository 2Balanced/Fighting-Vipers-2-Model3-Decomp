/* FUNC 0x411CC 0x84 */
extern unsigned char *D_B4368[];
extern unsigned short D_FF980002;
extern unsigned char D_A13EC[];

unsigned char *F_411CC(unsigned short a, unsigned char b)
{
    unsigned int i = (a - 1) & 0x1FFF;
    unsigned char *p;
    unsigned char c;

    if (i >= D_FF980002)
        return 0;
    p = D_B4368[i];
    p += 0xc;
    for (;;) {
        c = *p;
        if (c == b)
            return p;
        if (c == 0 || c == 8)
            return 0;
        p += D_A13EC[c];
    }
}
