/* FUNC 0x32CB4 0x98 */
extern int D_798000, D_798004;
extern int D_798008[];
extern void real3d_send(int, int *, int);

void F_32CB4(void)
{
    int *p;
    int i, j;

    D_798000 = 0x80c;
    p = &D_798000;
    p[1] = 0x80000000;
    for (i = 0; i < 128; i++)
        D_798008[i] = (unsigned char)(i * 4);
    for (j = 128; j < 256; j++)
        D_798008[j] = (unsigned char)((0x7F - j) * 4);
    real3d_send(0x94000000, &D_798000, 0x102);
}
