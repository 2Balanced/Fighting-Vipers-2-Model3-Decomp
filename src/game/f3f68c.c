/* FUNC 0x3F68C 0x68 */
extern void F_3F5FC(void);
extern unsigned char D_5809EC[], D_580A02[];

void F_3F68C(int a, int b)
{
    unsigned char *p = &D_5809EC;
    unsigned char *q = &D_580A02;

    F_3F5FC();
    p[0] = a;
    q[0] = a;
    p[1] = b;
    q[1] = b;
}
