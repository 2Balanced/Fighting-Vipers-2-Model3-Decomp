/* FUNC 0x6DC74 0x78 */
/* RODATA 0xB2D88 */
extern int F_3DD5C();
extern void F_20408(char *, short *, int, int, int, int);
extern short D_30EDCC[];

void F_6DC74(unsigned char a, unsigned char b)
{
    char buf[256];

    F_3DD5C(buf, "%s");
    F_20408(buf, D_30EDCC, a, b, 0, 0);
}
