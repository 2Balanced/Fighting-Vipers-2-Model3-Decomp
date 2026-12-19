/* FUNC 0x70158 0x70 */
typedef struct {
    char pad0[0x27C];
    unsigned int total;         /* 0x27C */
    char pad1[0x5C0 - 0x280];
    unsigned int hist[33];      /* 0x5C0 */
} Stats;

extern Stats D_11F024;

/* Adds n to the bookkeeping total and counts it in a histogram of 0x80-wide
   buckets; anything past bucket 30 goes in bucket 31. The loop ends by
   setting i to 32. The bucket limit is a loop variable of its own: the
   compiler does not strength-reduce (i + 1) * 0x80 once i is assigned in
   the loop, so a separate li/addi 0x80 counter is written as one. */
void F_70158(unsigned int n)
{
    unsigned char i;
    unsigned int lim;

    D_11F024.total += n;
    for (i = 0, lim = 0x80; i <= 32; i++, lim += 0x80) {
        if (n <= lim || i == 31) {
            D_11F024.hist[i]++;
            i = 32;
        }
    }
}
