/* FUNC 0x743C4 0x4C */
typedef struct {
    char pad[0x24];
    float m[12];
} T;

extern int D_580E00;
extern T *D_274DB4[];
extern int D_580E20;
extern float D_580DB8, D_580DBC, D_580E24;

void F_743C4(void)
{
    T *p;
    float *m;

    p = D_274DB4[D_580E00];
    D_580E20 = (int)p;
    m = p->m;
    D_580DB8 = m[9];
    D_580DBC = m[10];
    D_580E24 = m[11];
}
