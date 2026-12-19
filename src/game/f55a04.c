/* FUNC 0x55A04 0x20 */
typedef struct {
    int a;
    int b;
    char pad[0x7FF];
} T;

extern T D_33BCDC[];

void F_55A04(int i)
{
    D_33BCDC[i].a = 0;
    D_33BCDC[i].b = 0;
}
