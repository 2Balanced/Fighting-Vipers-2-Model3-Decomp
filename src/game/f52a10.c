/* FUNC 0x52A10 0x88 */
typedef struct {
    char pad[0x14];
    int count;                      /* 0x14 */
    char pad2[0x2378 - 0x18];
    int a;                          /* 0x2378 */
    int b;                          /* 0x237C */
} Obj;

extern Obj *D_274D94[];
extern int D_274D9C[];
extern int D_274DA4[];
extern Obj *D_274DB4[];
extern int D_274DD4[];
extern void F_546BC(void);

void F_52A10(void)
{
    int i;
    Obj *o;

    for (i = 0; i < 2; i++) {
        o = D_274D94[i];
        o->a = D_274D9C[i];
        o->b = D_274DA4[i];
    }
    for (i = 0; i < 8; i++)
        D_274DB4[i]->count = D_274DD4[i];
    F_546BC();
}
