/* FUNC 0x5E968 0x130 */
/* RODATA 0xB1508 */
extern unsigned short D_266BC8[], D_266D0C[], D_2661A8[], D_2662EC[], D_266430[], D_266574[], D_2666B8[], D_2667FC[];
extern unsigned char D_58145A, D_58145F;
extern int D_581448;
extern void F_3BC18(unsigned short *, short, short, short, short);

void F_5E968(void)
{
    unsigned short *a[8] = {
        D_266BC8,
        D_266D0C,
        D_2661A8,
        D_2662EC,
        D_266430,
        D_266574,
        D_2666B8,
        D_2667FC,
    };
    int n = 7;

    if (D_58145A != 3 && D_58145F == 0) {
        if (D_581448 >= 60)
            n = 0;
        else if (D_581448 >= 55)
            n = 1;
        else if (D_581448 >= 46)
            n = 2;
        else if (D_581448 >= 36)
            n = 3;
        else if (D_581448 >= 25)
            n = 4;
        else if (D_581448 >= 14)
            n = 5;
        else if (D_581448 >= 8)
            n = 6;
        F_3BC18(a[n], 0x2C, 0x14, 2, 0);
    }
}
