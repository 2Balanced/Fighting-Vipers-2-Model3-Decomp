/* FUNC 0x56430 0xB0 */
/* The header word that puts a texture on page a of the texture memory. b keeps its upper part and
   the two fields for the size (w at bits 14-16, h at 17-19); half of a is split into two
   coordinates whose width depends on that size, and bit 20 says whether a is even. `one` is a
   variable: as a literal it is loaded after the first shift count. */
unsigned int texture_page_word(int a, unsigned int b)
{
    int x, w, h, one, m, k, t, m2, k2, t2;
    unsigned int r;

    r = b & 0xFFEFC000;
    w = (b >> 14) & 7;
    h = (b >> 17) & 7;
    x = a / 2;
    one = 1;
    m = ((one << (4 - h)) - 1) << (5 - h);
    k = one << ((4 - h) * 2 + 2);
    t = ((x & m) >> (5 - h)) | ((x & k) >> (6 - h));
    r |= ((t << w) | 0x60) << 7;
    m2 = (one << (5 - w)) - 1;
    k2 = one << ((4 - w) * 2 + 1);
    t2 = (x & m2) | ((x & k2) >> (4 - w));
    r |= 0x40 | (t2 << h);
    return r | ((~a & 1) << 20);
}
