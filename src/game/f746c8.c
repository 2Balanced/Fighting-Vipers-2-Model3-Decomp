/* FUNC 0x746C8 0x68 */
extern int F_3DD5C();
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];
extern char D_B42BC[];
extern char *D_580E98;

void F_746C8(int a, int b, int c)
{
    char buf[256];

    F_3DD5C(buf, D_B42BC, a, b, c);
    draw_text(buf, D_30EDCC, 0xe, D_580E98 + 0xb, 0, 0);
}
