/* FUNC 0x337AC 0x4C */
#include "ppc.h"

/* Writes two select bits to the control port at 0xFE10000C, reads the
   status port, then writes them again with bit 6 set; returns status bit 5. */
int F_337AC(unsigned int a, unsigned int b)
{
    volatile unsigned char *ctrl = (volatile unsigned char *)0xFE10000C;
    unsigned int s;

    a = (a & 1) << 5;
    b = (b & 1) << 2;
    *ctrl = a | b | 0x80;
    SYNC();
    s = *(volatile unsigned char *)0xFE100010;
    SYNC();
    b |= 0x40;
    *ctrl = a | b | 0x80;
    SYNC();
    return (s >> 5) & 1;
}
