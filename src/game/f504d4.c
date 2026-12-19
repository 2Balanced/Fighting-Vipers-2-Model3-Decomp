/* FUNC 0x504D4 0x48 */
typedef struct {
    char pad[0x34];
    int a;      /* 0x34 */
    int b;      /* 0x38 */
    int c;      /* 0x3C */
    int d;      /* 0x40 */
} Sub;

typedef struct {
    Sub *sub;       /* 0x0 */
    char pad[0x14];
} Ent;              /* size 0x18 */

extern int D_75164;
extern Ent D_8CEFC[];

void F_504D4(void)
{
    int i;
    int zero = 0;
    Sub *s;

    for (i = 0; i < D_75164; i++) {
        s = D_8CEFC[i].sub;
        s->a = zero;
        s->b = zero;
        s->c = zero;
        s->d = zero;
    }
}
