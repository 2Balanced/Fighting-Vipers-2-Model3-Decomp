/* FUNC 0x74750 0x28 */
void F_74750(int c)
{
    volatile unsigned char *p = (volatile unsigned char *)0xFE040010;
    int i;

    for (i = 0; i < 100000; i++)
        *p = c;
}
