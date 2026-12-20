/* FUNC 0x546F4 0x24 */
/* Copies 28 matrices. */
void copy_pose(float *src, float *dst)
{
    unsigned int i;

    for (i = 0; i < 336; i++)
        *dst++ = *src++;
}
