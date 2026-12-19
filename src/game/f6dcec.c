/* FUNC 0x6DCEC 0x88 */
/* RODATA 0xB2D8C */
extern int F_3DD5C();
extern void F_20408(char *, short *, int, int, int, int);
extern short D_30EDCC[];

void F_6DCEC(unsigned short a, char *b, unsigned char c, unsigned char d)
{
    char buf[256];

    F_3DD5C(buf, " %04x%s", a, b);
    F_20408(buf, D_30EDCC, c + 8, d, 0, 0);
}
