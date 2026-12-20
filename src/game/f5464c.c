/* FUNC 0x5464C 0x70 */
/* DATA 0x274EAC */
typedef struct {
    char pad0[0x60];
    char a[0x6C - 0x60];        /* 0x60 */
    char b[0x110 - 0x6C];       /* 0x6C */
    char c[1];                  /* 0x110 */
} Obj;

extern void F_544DC(char *, char *);
extern void F_54394(char *, char *, unsigned char);
extern int D_274FD4;

int D_274EAC[] = {1, 0, 2, 1};
int D_274EBC[] = {1, 0, 1, 0, 0, 0, 0};

void F_5464C(Obj *o)
{
    F_544DC(o->b, D_274EAC);
    F_544DC(o->c, D_274EBC);
    F_54394(o->a, o->a, D_274FD4);
}
