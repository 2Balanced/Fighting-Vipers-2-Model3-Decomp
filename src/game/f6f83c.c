/* FUNC 0x6F83C 0x84 */
#include "book.h"

extern Clock D_580B7C;

/* Splits a time in frames into days, hours, minutes and seconds. */
void split_time(unsigned int t)
{
    D_580B7C.days = t / 4924800;
    D_580B7C.hours = (t / 205200) % 24;
    D_580B7C.minutes = (t / 3420) % 60;
    D_580B7C.seconds = (t / 57) % 60;
}
