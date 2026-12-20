/* FUNC 0x37AE0 0x78 */
/* RODATA 0xA0ED4 */
extern int F_3DD5C();
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];

void F_37AE0(unsigned char a, unsigned char b)
{
    char buf[256];

    F_3DD5C(buf, "%04x");
    draw_text(buf, D_30EDCC, a, b, 0, 0);
}
