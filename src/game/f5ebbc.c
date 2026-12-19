/* FUNC 0x5EBBC 0xB8 */
extern unsigned char D_279656;
extern int D_5819F8;
extern void F_209B8(int, int, int, int);
extern int D_B1598[];

void F_5EBBC(void)
{
    int buf[30];
    unsigned char i;

    memcpy(buf, D_B1598, 0x78);
    if (!(D_5819F8 & 7)) {
        for (i = 0; i <= 10; i++)
            F_209B8(buf[D_279656], i + 10, 0, 0x38);
        if (++D_279656 > 29)
            D_279656 = 0;
    }
}
