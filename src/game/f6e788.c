/* FUNC 0x6E788 0x68 */
extern signed char D_580D7C;

/* Adds a to *p and wraps it into 1..lim, lim being 27, or 15 while
   D_580D7C is set: at 0 or below it becomes lim, above lim it becomes 1.
   The limit is an if statement: the compiler turns it into masks, and its
   jump on !D_580D7C is what makes the != 0 mask go through abs (extsb,
   srawi, xor, subf); a ?: gives the == 0 mask (addic, subfe) instead. */
void F_6E788(signed char a, signed char *p)
{
    int lim;

    if (!D_580D7C)
        lim = 27;
    else
        lim = 15;
    *p += a;
    if (*p <= 0)
        *p = lim;
    else if (*p > lim)
        *p = 1;
}
