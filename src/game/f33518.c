/* FUNC 0x33518 0x3C */
/* The original's frame is only 0x10 bytes, with the word at 8(r1). GCC rounds the
   space for locals up to 16 bytes (frame 0x20) unless it is nothing at all, so the
   array has no elements: perhaps the last index written as its size. */
extern int F_33418(int, int *, int);

int F_33518(int a)
{
    int args[0];

    args[0] = 0xDEADDEAD;
    return F_33418((a << 30) | 0x08000000, args, 1);
}
