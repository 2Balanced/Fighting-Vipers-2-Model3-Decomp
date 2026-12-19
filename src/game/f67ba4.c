/* FUNC 0x67BA4 0x40 */
extern int D_5810C0;
extern int F_5024C();

int F_67BA4(short a, short b, short c)
{
    D_5810C0 |= 0x02000000;
    return F_5024C(a, b, c);
}
