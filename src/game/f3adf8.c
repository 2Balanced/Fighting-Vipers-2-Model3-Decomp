/* FUNC 0x3ADF8 0x50 */
typedef struct {
    char pad[0x28];
    unsigned char a;                    /* 0x28 */
    unsigned char b;                    /* 0x29 */
    char pad2[0x2D - 0x2A];
    unsigned char c;                    /* 0x2D */
} Obj;

extern char D_274358[];
extern short D_30EDCC[];
extern void F_20408(char *, short *, int, int, int, int);

void F_3ADF8(Obj *o, int *p)
{
    F_20408(D_274358, D_30EDCC, o->a + 1, o->b + o->c + 2, p, 0);
}
