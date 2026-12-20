/* FUNC 0x3ADF8 0x50 */
/* DATA 0x274358 */
typedef struct {
    char pad[0x28];
    unsigned char a;                    /* 0x28 */
    unsigned char b;                    /* 0x29 */
    char pad2[0x2D - 0x2A];
    unsigned char c;                    /* 0x2D */
} Obj;

extern short D_30EDCC[];
extern void draw_text(char *, short *, int, int, int, int);

char D_274358[4] = "\034";

void F_3ADF8(Obj *o, int *p)
{
    draw_text(D_274358, D_30EDCC, o->a + 1, o->b + o->c + 2, p, 0);
}
