/* FUNC 0x6C900 0x130 */
extern unsigned char text_layer[];
extern void pmg_draw_model(int);

/* Draws the pieces of the ground in view, and shows them as letters. Nothing calls it. */
void ground_draw_visible_debug(short *t, int (*m)[7], int x0, int y0)
{
    int i, j, pos;
    short *q;
    int k = 0;

    for (i = 0; i < 6; i++) {
        for (j = 0; j < 6; k++, j++) {
            pos = (i + y0) * 64 + 2;
            q = (short *)text_layer + (pos + (j + x0));
            if ((m[i][j] & m[i + 1][j] & m[i][j + 1] & m[i + 1][j + 1]) == 0) {
                *q = 0x41;
                if (t[k] != -1) {
                    pmg_draw_model(t[k]);
                    *q = 0x43;
                }
            } else {
                *q = 0x20;
            }
        }
    }
}
