/* FUNC 0x6E82C 0x48 */
extern unsigned char D_580D75;

void F_6E82C(signed char a, signed char *p)
{
    D_580D75 = 0;
    *p += a;
    if (*p <= 0)
        *p = 9;
    else if (*p > 9)
        *p = 1;
}
