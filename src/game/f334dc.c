/* FUNC 0x334DC 0x3C */
extern int real3d_send(int, int *, int);

int F_334DC(int n, int a, int b, int c)
{
    int args[3];

    args[0] = a;
    args[1] = b;
    args[2] = c;
    return real3d_send(0x1C000000 | (n << 30), args, 3);
}
