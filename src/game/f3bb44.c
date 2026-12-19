/* FUNC 0x3BB44 0xD4 */
typedef struct {
    unsigned short *p;
    int k;
} Spr;

extern Spr D_FFDE0004[];
extern short D_3131CC[];
extern unsigned short D_30EDCC[];

void F_3BB44(int n, short x, short y)
{
    unsigned short *p;
    int w, h, i, j, c, row;
    unsigned int col;

    p = (D_FFDE0004 + n)->p;
    w = *p++;
    h = *p++;
    c = D_3131CC[D_FFDE0004[n].k] << 4;
    row = y;
    for (j = 0; j < h; j++, row++) {
        col = x;
        for (i = 0; i < w; i++, col++) {
            if (col <= 0x3E)
                D_30EDCC[row * 64 + col] = *p++ + c;
            else
                p++;
        }
    }
}
