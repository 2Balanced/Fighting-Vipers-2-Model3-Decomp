/* FUNC 0x52A10 0x88 */
/* DATA 0x274D9C */
typedef struct {
    char pad[0x14];
    int count;                      /* 0x14 */
    char pad2[0x2378 - 0x18];
    void *a;                        /* 0x2378 */
    void *b;                        /* 0x237C */
} Obj;

extern Obj *D_274D94[];
extern Obj *D_274DB4[];
extern int D_274DD4[];
extern void F_546BC(void);

extern char D_334EBC[];
extern char D_329E60[];
extern char D_329D18[];
extern char D_3281EC[];

void *D_274D9C[] = {D_334EBC, D_329E60};
void *D_274DA4[] = {D_329D18, D_3281EC};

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
