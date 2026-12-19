/* FUNC 0x6F8C0 0x50 */
typedef struct {
    unsigned short min;     /* 0x0 */
    unsigned short sec;     /* 0x2 */
    unsigned short tick;    /* 0x4, 64 per second */
} Clock;

extern Clock D_580B7C;

/* Splits a count of 1/64 s ticks into minutes, seconds and ticks. */
void F_6F8C0(unsigned int t)
{
    D_580B7C.min = t / 3840 % 60;
    D_580B7C.sec = (t >> 6) % 60;
    D_580B7C.tick = t & 0x3F;
}
