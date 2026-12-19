/* FUNC 0x5051C 0x9C */
typedef struct {
    unsigned int flags;      /* 0x0 */
    char pad[0x2C];
    unsigned int a;          /* 0x30 */
    unsigned int b;          /* 0x34 */
    unsigned int c;          /* 0x38 */
    unsigned int d;          /* 0x3C */
    unsigned int e;          /* 0x40 */
} Sub;

typedef struct {
    Sub *sub;                /* 0x0 */
    char pad[0x14];
} Ent;

extern unsigned int D_591D14;
extern int D_75164;
extern Ent D_8CEFC[];

void F_5051C(void)
{
    int i;
    Sub *s;

    if (D_591D14 & 0x4000000)
        return;
    for (i = 0; i < D_75164; i++) {
        s = D_8CEFC[i].sub;
        if (s->flags & 1) {
            s->e++;
            if (s->a > s->b)
                s->b = s->a;
            s->d += s->a;
            if (s->e == 0)
                s->c = s->e;
            else
                s->c = s->d / s->e;
        }
    }
}
