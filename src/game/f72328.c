/* FUNC 0x72328 0x6C */
extern unsigned char credit_take(unsigned char, int, int);
extern unsigned int D_5813F0;

/* Takes a credit for going on after a match between two. */
void credit_continue_vs(unsigned char a)
{
    if (credit_take(a, 0, 1)) {
        if (a == 1)
            D_5813F0 |= 0x20000000;
        else
            D_5813F0 |= 0x10000000;
    }
}
