/* FUNC 0x3B920 0x8C */
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern char D_2746A8[];
extern short text_layer[];

/* Writes the number b with the format a at (c, d). */
void print_int(int a, int b, int c, int d)
{
    sprintf(D_2746A8, a, b);
    draw_text(D_2746A8, text_layer, c, d, 0, 0);
}
