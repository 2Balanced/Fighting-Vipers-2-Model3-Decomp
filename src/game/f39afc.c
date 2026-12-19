/* FUNC 0x39AFC 0x288 */
/* RODATA 0xA1178 */
typedef struct {
    char pad0[0xC];
    char *name;                    /* 0xC */
    union { int i; float f; } step;        /* 0x10 */
    union { int i; float f; int *p; } lo;  /* 0x14 */
    union { int i; float f; int *p; } hi;  /* 0x18 */
    unsigned char type;            /* 0x1C */
    unsigned char b1D;             /* 0x1D */
    unsigned char kind;            /* 0x1E */
    unsigned char b1F;
} Item;                            /* 0x20 */

typedef struct {
    int *w0;                       /* 0x0 */
    int w4;                        /* 0x4 */
    char pad8[0x1C - 8];
    Item *items;                   /* 0x1C */
    char pad20[0x2C - 0x20];
    unsigned char top;             /* 0x2C */
    unsigned char sel;             /* 0x2D */
} Win;

extern Win *D_79F58[];
extern int D_115734;
extern float D_115738;
extern float F_3A9DC(char *p, int *q, unsigned int type);
extern int F_3A94C(char *p, int *q, unsigned int type);
extern void F_3AAEC(char *p, int *q, unsigned int type, float f);
extern void F_3AA68(char *p, int *q, unsigned int type, int val);

void F_39AFC(int id, int fast, int d)
{
    Win *p, *q;
    Item *it;

    if (id == -1)
        return;
    p = D_79F58[id];
    if (p->w4 != 0)
        q = D_79F58[p->w4];
    else
        q = p;
    it = &q->items[p->top + p->sel];
    if (it->step.i == 0)
        return;
    switch (it->kind) {
    case 0:
    case 1: {
        float s = it->step.f;
        float v;

        if (fast == 1)
            s *= D_115738;
        s *= d;
        v = F_3A9DC(it->name, p->w0, it->type) + s;
        if (it->b1D != 0) {
            float hi = it->hi.f;
            float lo = it->lo.f;

            if (v > hi)
                v = hi;
            if (v < lo)
                v = lo;
        }
        F_3AAEC(it->name, p->w0, it->type, v);
        break;
    }
    case 2: case 3: case 4: case 5: case 6: case 7: case 15: {
        int s = it->step.i;
        int v, hi, lo;

        if (fast == 1)
            s *= D_115734;
        s *= d;
        v = F_3A94C(it->name, p->w0, it->type) + s;
        if (it->b1D != 0) {
            if (it->b1D == 1) {
                hi = it->hi.i;
                lo = it->lo.i;
            } else {
                hi = *it->hi.p;
                lo = *it->lo.p;
            }
            v = v <= hi ? v : hi;
            v = v >= lo ? v : lo;
        }
        F_3AA68(it->name, p->w0, it->type, v);
        break;
    }
    case 14: {
        int v = F_3A94C(it->name, p->w0, it->type);

        F_3AA68(it->name, p->w0, it->type, v ^ (1 << (0x1F - it->b1D)));
        break;
    }
    case 16:
        break;
    }
}
