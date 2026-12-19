/* FUNC 0x3C0C8 0x9C */
typedef struct {
    char pad[0x2E0];
    short *font;        /* 0x2E0: font sheet, 4-byte header */
    int pal;            /* 0x2E4: palette index */
} TextCtl;

extern TextCtl D_FFDE0004;
extern short D_30EDCC[];        /* text map, 64 cells per row */
extern short D_3131CC[];        /* palette table */

void F_3C0C8(short c, short x, short y)
{
    short *dst, *src, *d, *s;
    int pal;
    int i, j;

    src = D_FFDE0004.font;
    src += 2;
    dst = &D_30EDCC[y * 64 + x];
    pal = D_3131CC[D_FFDE0004.pal] * 16;
    src += c * 2;
    for (j = 0; j < 4; j++) {
        d = dst;
        s = src;
        for (i = 0; i < 2; i++)
            *d++ = *s++ + pal;
        dst += 64;
        src += 20;
    }
}
