/* FUNC 0x348E8 0x5E4 */
typedef struct {
    unsigned int valid : 1;
    unsigned int pad : 11;
    unsigned int p : 4, v : 4, e : 4, r : 4, j : 4;
} Ver;

extern Ver D_580CA4;
extern unsigned char D_580C18;
extern int D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48, D_580C54;
extern unsigned int D_300288[], D_300000[];
extern char D_15[], D_16[], D_17[], D_18[], D_19[], D_1A[];
extern void jtag_scan();
extern void fatal_error(char *);

/* Stops with an error unless every chip identifies itself as it should, and notes their
   revisions. */
void jtag_check_chips(void)
{
    unsigned int buf[12];
    int m[2];
    unsigned int e, j, r, v, p, p2, v2, p3, p4;

    m[0] = 3;
    m[1] = D_580C54;
    switch (D_580C18) {
    case 2:
        jtag_scan(buf, D_300288, D_300000, D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48, m);
        e = (buf[9] << 27) | (buf[8] >> 5);
        j = (buf[8] << 27) | (buf[7] >> 5);
        r = (buf[7] << 27) | (buf[6] >> 5);
        v = (buf[6] << 27) | (buf[5] >> 5);
        p = (buf[5] << 28) | (buf[4] >> 4);
        p2 = (buf[4] << 28) | (buf[3] >> 4);
        v2 = (buf[3] << 31) | (buf[2] >> 1);
        p3 = buf[1];
        p4 = buf[0];
        if ((e ^ 0x416C7057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((j ^ 0x416C3057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((r ^ 0x316C4057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((v ^ 0x416C5057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((p ^ 0x316C6057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((p2 ^ 0x316C6057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((v2 ^ 0x416C5057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((p3 ^ 0x316C6057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((p4 ^ 0x316C6057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if (e != 0x416C7057 && e != 0x516C7057)
            fatal_error(D_19);
        if (j != 0x416C3057)
            fatal_error(D_15);
        if (r != 0x316C4057)
            fatal_error(D_16);
        if (v != 0x416C5057 && v != 0x516C5057)
            fatal_error(D_17);
        if (p != 0x316C6057)
            fatal_error(D_18);
        if (p2 != 0x316C6057)
            fatal_error(D_18);
        if (v2 != 0x416C5057 && v2 != 0x516C5057)
            fatal_error(D_17);
        if (p3 != 0x316C6057)
            fatal_error(D_18);
        if (p4 != 0x316C6057)
            fatal_error(D_18);
        if (v != v2)
            fatal_error(D_17);
        break;
    case 1:
        jtag_scan(buf, D_300288, D_300000, D_580C4C, D_580BC4, D_580C50, D_580C44, D_580C48, m);
        e = (buf[6] << 31) | (buf[5] >> 1);
        j = (buf[5] << 31) | (buf[4] >> 1);
        r = (buf[4] << 31) | (buf[3] >> 1);
        v = (buf[3] << 31) | (buf[2] >> 1);
        p = buf[1];
        p2 = buf[0];
        if ((e ^ 0x416C7057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((j ^ 0x416C3057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((r ^ 0x316C4057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((v ^ 0x416C5057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((p ^ 0x316C6057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if ((p2 ^ 0x316C6057) & 0xFFFFFFF)
            fatal_error(D_1A);
        if (e != 0x416C7057 && e != 0x516C7057)
            fatal_error(D_19);
        if (j != 0x416C3057)
            fatal_error(D_15);
        if (r != 0x316C4057)
            fatal_error(D_16);
        if (v != 0x416C5057 && v != 0x516C5057)
            fatal_error(D_17);
        if (p != 0x316C6057)
            fatal_error(D_18);
        if (p2 != 0x316C6057)
            fatal_error(D_18);
        break;
    }
    D_580CA4.p = p >> 28;
    D_580CA4.v = v >> 28;
    D_580CA4.e = e >> 28;
    D_580CA4.r = r >> 28;
    D_580CA4.j = j >> 28;
    D_580CA4.valid = 1;
}
