/* FUNC 0x3B85C 0x74 */
extern int D_274688[], D_274698[];
extern void F_2034C(int, int, int);
extern void F_2027C(int, int, int);

void F_3B85C(int i)
{
    F_2034C(D_274688[i], 0x100, 0x80008000);
    F_2027C(D_274698[i], D_274688[i], 0x100);
}
