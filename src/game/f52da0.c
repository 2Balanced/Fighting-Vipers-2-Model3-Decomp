/* FUNC 0x52DA0 0x38 */
typedef struct {
    char pad[8];
    int a;    /* 0x8 */
    int b;    /* 0xC */
} T;

extern T *D_274DB4[];
extern int D_274DF4[];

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
