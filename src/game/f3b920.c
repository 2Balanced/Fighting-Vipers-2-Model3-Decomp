/* FUNC 0x3B920 0x8C */
extern int F_3DD5C();
extern void draw_text(char *, short *, int, int, int, int);
extern char D_2746A8[];
extern short D_30EDCC[];

void F_3B920(int a, int b, int c, int d)
{
    F_3DD5C(D_2746A8, a, b);
    draw_text(D_2746A8, D_30EDCC, c, d, 0, 0);
}
