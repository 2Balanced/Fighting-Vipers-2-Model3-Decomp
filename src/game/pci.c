/* FUNC 0x3337C 0x214 */

/* Words to and from the Real3D board */

#include "ppc.h"
#include "player.h"
#include "task.h"

register Task *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern void pci_write(int, int, int, int, int, int);
extern int pci_read_r3(int, int, int, int, int, int);
extern void dma_wait(void);
extern void dma_copy(int, int *, int);

/* Three parameters: with five, the argument copies are scheduled differently. */

/* Writes a word to the configuration space of a PCI device. Nothing calls it. */
void pci_write_word(int a, int b, int c)
{
    pci_write(b, a, 0, 0, c, 4);
}

/* Reads a word from the configuration space of a PCI device. Nothing calls it. */
int pci_read_word(int a, int b)
{
    return pci_read_r3(b, a, 0, 0, 0, 4);
}

/* Copies memory with the DMA unit and waits until it is done. */
void dma_copy_and_wait(int a, int *p, int n)
{
    dma_copy(a, p, n);
    dma_wait();
}

/* Sends n words to the Real3D, with the bytes turned round on the way; the buffer stays as it
   was. */
int real3d_send(int a, int *p, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        STORE_LE32(&p[i], p[i]);
    dma_copy(a, p, n);
    dma_wait();
    for (i = 0; i < n; i++)
        STORE_LE32(&p[i], p[i]);
}

/* Copies n little-endian words from src to dst in the CPU's byte order. Nothing calls it. */
void copy_words_bswap(unsigned int *src, unsigned int *dst, unsigned int n)
{
    unsigned int i;

    for (i = 0; i < n; i++)
        dst[i] = LOAD_LE32(&src[i]);
}

/* Sends three numbers to unit 7 of the Real3D. real3d_start calls it once, before anything is loaded.
   The name rests on the third number: it is the word of the culling memory below which database_load
   puts the tables, 0x20000, and in the older revision both are 0x18000. What the first two say is not
   known (0x7FFC and 4; 0x5FFC and 4 in the older revision). */
int real3d_send_memory_layout(int n, int a, int b, int c)
{
    int args[3];

    args[0] = a;
    args[1] = b;
    args[2] = c;
    return real3d_send(0x1C000000 | (n << 30), args, 3);
}

/* The original's frame is only 0x10 bytes, with the word at 8(r1). GCC rounds the
   space for locals up to 16 bytes (frame 0x20) unless it is nothing at all, so the
   array has no elements: perhaps the last index written as its size. */

/* Writes 0xDEADDEAD to the Real3D's register at 0x08000000 + (a << 30): it takes over what it was
   sent. */
int real3d_flush(int a)
{
    int args[0];

    args[0] = 0xDEADDEAD;
    return real3d_send((a << 30) | 0x08000000, args, 1);
}

/* Sends e words to a place in the Real3D; its address is made of a kind (2 bits), a unit (4) and a
   word (24). */
void real3d_send_to(int a, int b, int c, void *d, int e)
{
    real3d_send((a << 30) | ((b & 0xF) << 26) | ((c & 0xFFFFFF) << 2), d, e);
}
