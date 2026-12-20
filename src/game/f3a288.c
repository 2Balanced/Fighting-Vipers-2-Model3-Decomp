/* FUNC 0x3A288 0x254 */
/* RODATA 0xA1180 */
/* DATA 0x2743A4 */
typedef struct {
    char pad0[0x1C];
    unsigned char b1C;             /* 0x1C */
    char pad1D[2];
    unsigned char type;            /* 0x1F */
} Item;                            /* 0x20 */

typedef struct {
    int w0;                        /* 0x0 */
    int w4;                        /* 0x4 */
    char pad8[0x18 - 8];
    char *title;                   /* 0x18 */
    Item *items;                   /* 0x1C */
    char pad20[4];
    unsigned short h24;            /* 0x24 */
    unsigned short n;              /* 0x26 */
    unsigned char x, y, w, h;      /* 0x28 */
    unsigned char top;             /* 0x2C */
    char pad2D[0x31 - 0x2D];
    unsigned char b31;             /* 0x31 */
} Win;

extern Win *D_79F58[];
extern char D_B4350[];
extern unsigned char D_30EDCC[];
extern int F_3DD5C(char *, const char *, ...);
extern void F_3A8D8(char *p, unsigned int n);
extern void F_3ACC8(char *, unsigned int);
extern char *F_3AD0C(char *dst, char *src, unsigned int n);
extern void str_ncopy(char *, char *, int);
extern void draw_text(char *, unsigned char *, int, int, int, int);
extern void F_3AFB8(Win *, Item *, char *), F_3B124(Win *, Item *, char *), F_3AE48(Win *, Item *, char *);
extern void F_3A4DC(Item *, int, char *, int, int, int);

unsigned int D_2743A4 = 0;

void F_3A288(Win *p, int attr)
{
    char s[0x80], buf[0x80];
    Win *q;
    Item *it, *items;
    unsigned int i, k, n;

    if (p->w4 != 0)
        q = D_79F58[p->w4];
    else
        q = p;
    F_3A8D8(s, 0x43);
    if (p->h24 == 0) {
        str_ncopy(s + 1, D_B4350, p->w);
    } else {
        F_3DD5C(buf, " (%d,%d)", p->x, p->y);
        str_ncopy(s + 1, p->title, 0x40);
        F_3AD0C(s + 1, buf, 0x40);
    }
    F_3ACC8(s, p->w);
    draw_text(s + 1, D_30EDCC, p->x + 1, p->y + 1, attr, 0);
    k = p->top;
    n = q->n;
    for (i = 0; i < p->h; i++, k++) {
        if (k < n) {
            items = q->items;
            it = &items[k];
        }
        if (it->type == 4) {
            if (it->b1C == 0) {
                F_3AFB8(p, it, s);
                return;
            }
            F_3B124(p, it, s);
            return;
        }
        if (it->type == 3) {
            F_3AE48(p, it, s);
            return;
        }
        F_3A8D8(s, 0x43);
        if (k < n) {
            items = q->items;
            D_2743A4 = k;
            it = &items[k];
            F_3A4DC(it, i, s, p->w, p->w0, p->b31);
        }
        F_3ACC8(s, p->w);
        draw_text(s + 1, D_30EDCC, p->x + 1, p->y + 2 + i, attr, 0);
    }
}
