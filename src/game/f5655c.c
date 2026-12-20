/* FUNC 0x5655C 0x250 */
/* The decoder of Okumura's LZSS.C, made to stop after a time slice and go on
   in the next call; lzss_set_output after it sets the output address. */
extern int D_2750BC, D_2750C0, D_2750C4;
extern unsigned char D_33E504[];
extern unsigned char *D_580D18, *D_580D1C, *D_580D3C, D_3C2D84[];
extern int D_580D14, D_580D28;
extern unsigned int D_580D2C;
extern unsigned char D_58FDBB;
extern int frame_time_us(void);

#define GETC(c) { c = *src++; if (--n == 0) break; }

/* Unpacks LZSS data. It stops when the frame is over and goes on in the next call. */
void lzss_unpack(unsigned char *src, int n, unsigned char *dst)
{
    unsigned int i, flags;
    int r;

    D_2750C0 = 1;
    if (D_2750BC == 0) {
        n++;
        src++;
        dst++;
        for (i = 0; i < 0xFEE; i++)
            D_33E504[i] = 0;
        r = 0xFEE;
        flags = 0;
    } else {
        src = D_580D18;
        n = D_580D14;
        dst = D_580D1C;
        flags = D_580D2C;
        r = D_580D28;
    }
    for (;;) {
        unsigned int j, k;
        int c;

        if (((flags >>= 1) & 0x100) == 0) {
            GETC(c);
            flags = c | 0xFF00;
        }
        if (flags & 1) {
            GETC(c);
            *dst++ = c;
            D_33E504[r++] = c;
            r &= 0xFFF;
        } else {
            GETC(i);
            GETC(j);
            i |= (j & 0xF0) << 4;
            j = (j & 0xF) + 2;
            for (k = 0; k <= j; k++) {
                c = D_33E504[(i + k) & 0xFFF];
                *dst++ = c;
                D_33E504[r++] = c;
                r &= 0xFFF;
            }
        }
        if (D_58FDBB == 0 || (frame_time_us(), frame_time_us() <= 0x40C8))
            continue;
        D_580D18 = src;
        D_580D14 = n;
        D_580D1C = dst;
        D_580D2C = flags;
        D_580D28 = r;
        D_2750C0 = 0;
        D_2750BC = 1;
        D_2750C4++;
        return;
    }
    D_2750C0 = 0;
    D_2750BC = 0;
}

/* Sets another place for what lzss_unpack writes. Nothing calls it. */
void lzss_set_output(void)
{
    D_580D3C = D_3C2D84;
}
