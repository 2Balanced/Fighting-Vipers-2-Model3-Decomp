/* FUNC 0x73B38 0x148 */
typedef struct {
    int flags;                     /* 0x00 */
    int a4[8];                     /* 0x04 */
    int a24[8];                    /* 0x24 */
    float f44[8];                  /* 0x44 */
    unsigned short a64[8];         /* 0x64 */
} Q;

typedef struct {
    char pad0[0xC];
    Q *q;                          /* 0x0C */
    char pad10[0x1E - 0x10];
    unsigned short s1E;            /* 0x1E */
} Arg;

typedef struct {
    int on;                        /* 0x00 */
    float f4;                      /* 0x04 */
    char pad8[0x10 - 8];
    int w10;                       /* 0x10 */
    char pad14[0x18 - 0x14];
    int w18;                       /* 0x18 */
    unsigned short s1C;            /* 0x1C */
    unsigned short s1E;            /* 0x1E */
    unsigned short s20;            /* 0x20 */
} Obj;

typedef struct Node Node;

extern Obj *D_274DB4[];
extern Node *D_274DD4[];
extern void F_53E74(int, int, Node *, int);
extern void F_52A98(Node *, Node *);
extern void F_53C64(Obj *, unsigned short);

void F_73B38(Arg *p)
{
    Q *q = p->q;
    int flags = q->flags;
    int *a = q->a24;
    int *b = q->a4;
    float *f = q->f44;
    unsigned short *c = q->a64;
    int mask = q != 0;
    int i;

    for (i = 0; i < 8; i++, c++, b++, a++, mask <<= 1) {
        Obj *o = D_274DB4[i];

        if (flags & mask) {
            o->on = 1;
            o->s1E = 1;
            o->w10 = *a;
            o->w18 = *b;
            o->f4 = *f;
            o->s1C = *c;
            o->s20 = p->s1E;
            F_53E74(0, 4, D_274DD4[i], o->w10);
            F_52A98(D_274DD4[i], 0);
            F_53C64(o, *c);
        } else
            o->on = 0;
    }
}
