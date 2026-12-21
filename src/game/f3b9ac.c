/* FUNC 0x3B9AC 0x84 */
extern int sprintf();
extern void draw_text(char *, short *, int, int, int, int);
extern short text_layer[];
extern char print_buffer[];

/* Writes the number d with the format fmt at (b, c). d arrives in f1 and is passed on untouched:
   the crset before the call says a double goes in an FP register. */
void print_float(char *fmt, double d, int b, int c)
{
    sprintf(print_buffer, fmt, d);
    draw_text(print_buffer, text_layer, b, c, 0, 0);
}
