/* FUNC 0x74750 0x28 */
/* Sends a byte to the billboard for long enough that it is seen. */
void billboard_write(int c)
{
    volatile unsigned char *p = (volatile unsigned char *)0xFE040010;
    int i;

    for (i = 0; i < 100000; i++)
        *p = c;
}
