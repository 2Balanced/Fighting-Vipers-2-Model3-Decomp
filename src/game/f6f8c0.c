/* FUNC 0x6F8C0 0x50 */
#include "book.h"

extern Clock D_580B7C;

/* Splits a count of 1/64 s ticks into minutes, seconds and ticks. */
void split_match_time(unsigned int t)
{
    D_580B7C.days = t / 3840 % 60;
    D_580B7C.hours = (t >> 6) % 60;
    D_580B7C.minutes = t & 0x3F;
}
