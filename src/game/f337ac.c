/* FUNC 0x337AC 0x4C */
#include "ppc.h"

/* One step of the chips' test port: puts out TMS and TDI, reads TDO and pulses the clock. The two
   bits go to the port at 0xFE10000C, the status is read at 0xFE100010, then they are written again
   with bit 6 set. Returns bit 5 of the status. */
int jtag_clock(unsigned int a, unsigned int b)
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
