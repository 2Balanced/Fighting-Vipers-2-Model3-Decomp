/* FUNC 0x52DA0 0x38 */
/* DATA 0x274DF4 */
typedef struct {
    char pad[8];
    int a;    /* 0x8 */
    int b;    /* 0xC */
} T;

extern T *D_274DB4[];

int D_274DF4[] = {
    0x32FCD4, 0x33934C, 0x331948, 0x337A4C, 0x32E144, 0x33332C, 0x328334, 0x32C844, 0x40040000,
};

void F_52DA0(void)
{
    int i;
    T *t;

    for (i = 0; i < 8; i++) {
        t = D_274DB4[i];
        t->b = D_274DF4[i];
        t->a = 0;
    }
}
