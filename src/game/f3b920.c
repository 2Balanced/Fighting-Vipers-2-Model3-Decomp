/* FUNC 0x3B920 0x8C */
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern char print_buffer[];
extern short text_layer[];

/* Writes the number b with the format a at (c, d). */
void print_int(int a, int b, int c, int d)
{
    sprintf(print_buffer, a, b);
    draw_text(print_buffer, text_layer, c, d, 0, 0);
}
