/* FUNC 0x3337C 0x3C */
/* Three parameters: with five, the argument copies are scheduled differently. */
extern void F_7A80(int, int, int, int, int, int);

void F_3337C(int a, int b, int c)
{
    F_7A80(b, a, 0, 0, c, 4);
}
