/* FUNC 0x3AE48 0x170 */
typedef struct {
    int *w0;                       /* 0x0 */
    char pad4[0x28 - 4];
    unsigned char x;               /* 0x28 */
    unsigned char y;               /* 0x29 */
    unsigned char w;               /* 0x2A */
    char pad2B[0x2D - 0x2B];
    unsigned char top;             /* 0x2D */
} Win;

typedef struct {
    char pad0[8];
    char **names;                  /* 0x8 */
    char *data;                    /* 0xC */
    char pad10[0x1C - 0x10];
    unsigned char type;            /* 0x1C */
} Item;

extern unsigned char D_30EDCC[];
extern int F_3A94C(char *, int *, unsigned int);
extern void F_3A8D8(char *, unsigned int);
extern int F_3DD2C(const char *);
extern void str_ncopy(char *, char *, int);
extern void F_3ACC8(char *, unsigned int);
extern void draw_text(char *, unsigned char *, int, int, int, int);

void F_3AE48(Win *p, Item *q, char *s)
{
    char **names = q->names;
    unsigned int m = 0x80000000;
    unsigned int m2 = 0x8000;
    unsigned int i = 0;
    int bits = F_3A94C(q->data, p->w0, q->type);

    for (i = 0; i < 16; i++, m >>= 1, m2 >>= 1) {
        F_3A8D8(s, 0x43);
        if (m & bits) {
            char *t = names[i];
            unsigned int n = F_3DD2C(t);

            if (n < 12)
                n = 12;
            str_ncopy(s + 2, t, n);
        }
        if (m2 & bits) {
            char *t = names[i + 16];
            unsigned int n = F_3DD2C(t);

            if (n < 12)
                n = 12;
            str_ncopy(s + 0xF, t, n);
        }
        F_3ACC8(s, p->w);
        draw_text(s + 1, D_30EDCC, p->x + 1, p->y + p->top + 2 + i, 0, 0);
    }
}
