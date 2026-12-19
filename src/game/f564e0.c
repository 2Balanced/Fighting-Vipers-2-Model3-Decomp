/* FUNC 0x564E0 0x7C */
typedef struct {
    int a;
    int b;
    char pad[0x800];
} Entry;

extern int D_2750B8;
extern Entry D_33BCDC[];
extern int D_580D30, D_580D24;

void F_564E0(void)
{
    int i;

    D_2750B8 = 0;
    for (i = 0; i <= 4; i++)
        if (D_33BCDC[i].a != D_33BCDC[i].b)
            D_2750B8 |= 1 << i;
    if (D_580D30 != D_580D24)
        D_2750B8 |= 0x80000000;
}
