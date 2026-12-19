/* FUNC 0x546F4 0x24 */
void F_546F4(float *src, float *dst)
{
    unsigned int i;

    for (i = 0; i < 336; i++)
        *dst++ = *src++;
}
