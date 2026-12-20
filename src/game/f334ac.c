/* FUNC 0x334AC 0x30 */
#include "ppc.h"

/* Copies n little-endian words from src to dst in the CPU's byte order. Nothing calls it. */
void copy_words_bswap(unsigned int *src, unsigned int *dst, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        dst[i] = LOAD_LE32(&src[i]);
}
