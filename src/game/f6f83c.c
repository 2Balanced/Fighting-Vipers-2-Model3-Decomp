/* FUNC 0x6F83C 0x84 */
#include "book.h"

extern Clock time_parts;

/* Splits a time in frames into days, hours, minutes and seconds. */
void split_time(unsigned int t)
{
    time_parts.days = t / 4924800;
    time_parts.hours = (t / 205200) % 24;
    time_parts.minutes = (t / 3420) % 60;
    time_parts.seconds = (t / 57) % 60;
}
