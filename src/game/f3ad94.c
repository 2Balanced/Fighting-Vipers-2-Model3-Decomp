/* FUNC 0x3AD94 0x64 */
/* Makes the upper or the lower edge of a frame. */
void window_frame_line(unsigned char *dst, unsigned int n, int flag, unsigned char *src)
{
    unsigned int i;
    unsigned char a, b;

    for (i = 1; i < n + 1; i++)
        dst[i] = src[0];
    if (flag == 0)
        a = src[2];
    else
        a = src[4];
    if (flag == 0)
        b = src[3];
    else
        b = src[5];
    dst[0] = a;
    dst[i++] = b;
    dst[i] = 0;
}
