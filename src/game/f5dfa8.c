/* FUNC 0x5DFA8 0x68 */
extern char D_B106C[];
extern int sprintf();
extern void draw_big_text(char *, short, short, short);

/* Draws a number in a sliding line, if it is on the screen. */
void draw_slide_number(short a, short b)
{
    char buf[16];
    unsigned short u = b;
    short n = u;

    if (b >= 1 && b <= 0x3e) {
        sprintf(buf, D_B106C, (unsigned short)a);
        draw_big_text(buf, n, 1, 4);
    }
}
