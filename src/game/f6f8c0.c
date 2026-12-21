/* FUNC 0x6F8C0 0x50 */
#include "book.h"

extern Clock time_parts;

/* Splits a count of 1/64 s ticks into minutes, seconds and ticks. */
void split_match_time(unsigned int t)
{
    time_parts.days = t / 3840 % 60;
    time_parts.hours = (t >> 6) % 60;
    time_parts.minutes = t & 0x3F;
}
