/* FUNC 0x3B9AC 0x84 */
extern int F_3DD5C();
extern void draw_text(char *, short *, int, int, int, int);
extern short D_30EDCC[];
extern char D_2746A8[];

/* Prints d with fmt (F_3DD5C, sprintf-like) into D_2746A8 and hands the text
   to draw_text. d arrives in f1 and is passed on untouched: the crset before
   the call says a double goes in an FP register. */
void F_3B9AC(char *fmt, double d, int b, int c)
{
    F_3DD5C(D_2746A8, fmt, d);
    draw_text(D_2746A8, D_30EDCC, b, c, 0, 0);
}
