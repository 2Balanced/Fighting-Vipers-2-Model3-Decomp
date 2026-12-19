/* FUNC 0x32648 0x64 */
extern int D_580BEC;
extern int D_580C08;
extern int D_300144[];
extern void F_335A0();

void F_32648(int x)
{
    int out[2];
    int v[1];

    v[0] = x | 0x4000000;
    F_335A0(out, v, D_300144, D_580BEC + 0x20, 0, 0, 8, 5, &D_580C08);
}
