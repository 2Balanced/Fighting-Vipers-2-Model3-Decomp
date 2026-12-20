/* FUNC 0x5441C 0xC0 */
#define SWAP(bit) \
    t = (f & bit) ? -*a : *a; \
    *a = (f & bit) ? -*b : *b; \
    *b = t;

/* Exchanges the angles of two bones; flags says which values change their sign. */
void mirror_swap_angles(short *a, short *b, unsigned char f)
{
    short t;

    SWAP(1)
    a++;
    b++;
    SWAP(2)
    a++;
    b++;
    SWAP(4)
}
