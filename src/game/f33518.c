/* FUNC 0x33518 0x3C */
/* The original's frame is only 0x10 bytes, with the word at 8(r1). GCC rounds the
   space for locals up to 16 bytes (frame 0x20) unless it is nothing at all, so the
   array has no elements: perhaps the last index written as its size. */
extern int real3d_send(int, int *, int);

/* Writes 0xDEADDEAD to the Real3D's register at 0x08000000 + (a << 30): it takes over what it was
   sent. */
int real3d_flush(int a)
{
    int args[0];

    args[0] = 0xDEADDEAD;
    return real3d_send((a << 30) | 0x08000000, args, 1);
}
