/* FUNC 0x53E74 0x120 */
typedef struct Node {
    int w0, w4, w8, wC, w10;       /* 0x0 */
    int n;                         /* 0x14 */
    int cnt[6];                    /* 0x18 */
    float f30, f34, f38;           /* 0x30 */
    float f3C, f40, f44;           /* 0x3C */
    char pad48[0x78 - 0x48];
    struct Node *p78[11];          /* 0x78 */
} Node;                            /* 0xA4 */

typedef struct {
    int w0, w4, w8, wC;            /* 0x0 */
    float f10, f14, f18;           /* 0x10 */
    float f1C, f20, f24;           /* 0x1C */
    char pad28[0x34 - 0x28];
    int n;                         /* 0x34 */
    unsigned char *p38;            /* 0x38 */
} Src;                             /* 0x3C */

void F_53E74(int base, int n, Node *nodes, Src *src)
{
    Node *p = nodes;
    int i, j, zero = 0;

    for (i = 0; i < n; i++, p++, src++) {
        p->w4 = src->w0;
        p->w8 = src->w4;
        p->wC = src->w8;
        p->w10 = src->wC;
        p->f3C = src->f1C;
        p->f40 = src->f20;
        p->f44 = src->f24;
        p->f30 = src->f10;
        p->f34 = src->f14;
        p->f38 = src->f18;
        p->cnt[0] = zero;
        p->cnt[1] = zero;
        p->cnt[2] = zero;
        p->cnt[3] = zero;
        p->cnt[4] = zero;
        p->cnt[5] = zero;
        p->w0 = i + base;
        p->n = src->n;
        for (j = 0; j < p->n; j++)
            p->p78[j] = &nodes[src->p38[j] - base];
    }
}
