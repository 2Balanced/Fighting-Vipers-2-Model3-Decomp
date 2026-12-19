/* FUNC 0x52D40 0x38 */
typedef struct {
    char pad[0x2380];
    int a;      /* 0x2380 */
    int b;      /* 0x2384 */
} T;

extern T *D_274D94[];
extern int D_274DAC[];

void F_52D40(void)
{
    int i;

    for (i = 0; i < 2; i++) {
        T *o = D_274D94[i];
        o->a = D_274DAC[i];
        o->b = 0;
    }
}
