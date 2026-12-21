/* FUNC 0x5655C 0x250 */
/* The decoder of Okumura's LZSS.C, made to stop after a time slice and go on
   in the next call; after it a small function for the RAM objects. */
extern int lzss_retry, lzss_running, lzss_miss;
extern unsigned char lzss_window[];
extern unsigned char *lzss_src, *lzss_dst, *ramobj_dma_end, ramobj_dma_list[];
extern int lzss_left, lzss_ring_pos;
extern unsigned int lzss_flags;
extern unsigned char load_in_spare_time;
extern int frame_time_us(void);

#define GETC(c) { c = *src++; if (--n == 0) break; }

/* Unpacks LZSS data. It stops when the frame is over and goes on in the next call. */
void lzss_unpack(unsigned char *src, int n, unsigned char *dst)
{
    unsigned int i, flags;
    int r;

    lzss_running = 1;
    if (lzss_retry == 0) {
        n++;
        src++;
        dst++;
        for (i = 0; i < 0xFEE; i++)
            lzss_window[i] = 0;
        r = 0xFEE;
        flags = 0;
    } else {
        src = lzss_src;
        n = lzss_left;
        dst = lzss_dst;
        flags = lzss_flags;
        r = lzss_ring_pos;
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
            lzss_window[r++] = c;
            r &= 0xFFF;
        } else {
            GETC(i);
            GETC(j);
            i |= (j & 0xF0) << 4;
            j = (j & 0xF) + 2;
            for (k = 0; k <= j; k++) {
                c = lzss_window[(i + k) & 0xFFF];
                *dst++ = c;
                lzss_window[r++] = c;
                r &= 0xFFF;
            }
        }
        if (load_in_spare_time == 0 || (frame_time_us(), frame_time_us() <= 0x40C8))
            continue;
        lzss_src = src;
        lzss_left = n;
        lzss_dst = dst;
        lzss_flags = flags;
        lzss_ring_pos = r;
        lzss_running = 0;
        lzss_retry = 1;
        lzss_miss++;
        return;
    }
    lzss_running = 0;
    lzss_retry = 0;
}

/* Empties the list of RAM objects for the DMA. Nothing calls it: ramobj and ramobj_step (src/asm/parts.s)
   do it themselves. */
void ramobj_clear_dma_list(void)
{
    ramobj_dma_end = ramobj_dma_list;
}
