/* FUNC 0x32D4C 0x74 */
extern int D_798000, D_798004;
extern int D_798008[];
extern void real3d_send(int, int *, int);

void F_32D4C(unsigned int a, unsigned char *src)
{
    int *p;
    int i;

    D_798000 = 0x20c;
    p = &D_798000;
    p[1] = (a << 6) + 0x80000000;
    for (i = 0; i < 64; i++)
        D_798008[i] = src[i];
    real3d_send(0x94000000, &D_798000, 0x42);
}
