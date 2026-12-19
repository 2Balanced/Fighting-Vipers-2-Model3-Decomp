/* FUNC 0x6C900 0x130 */
extern unsigned char D_30EDCC[];
extern void F_6B3C(int);

void F_6C900(short *t, int (*m)[7], int x0, int y0)
{
    int i, j, pos;
    short *q;
    int k = 0;

    for (i = 0; i < 6; i++) {
        for (j = 0; j < 6; k++, j++) {
            pos = (i + y0) * 64 + 2;
            q = (short *)D_30EDCC + (pos + (j + x0));
            if ((m[i][j] & m[i + 1][j] & m[i][j + 1] & m[i + 1][j + 1]) == 0) {
                *q = 0x41;
                if (t[k] != -1) {
                    F_6B3C(t[k]);
                    *q = 0x43;
                }
            } else {
                *q = 0x20;
            }
        }
    }
}
