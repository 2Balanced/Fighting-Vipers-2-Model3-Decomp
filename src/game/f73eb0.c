/* FUNC 0x73EB0 0x140 */
typedef struct Node Node;

typedef struct {
    int w0, w4;                    /* 0x0 */
    int w8, wC;                    /* 0x8 */
    int w10, w14;                  /* 0x10 */
    int w18;                       /* 0x18 */
    unsigned short h1C;            /* 0x1C */
    short s1E;                     /* 0x1E */
    short s20;                     /* 0x20 */
} Obj;

typedef struct {
    int w0;                        /* 0x0 */
    int w4[8];                     /* 0x4 */
    int w24[16];                   /* 0x24 */
    unsigned short h64[8];         /* 0x64 */
} Arg;

typedef struct {
    unsigned short *p0;
    char pad4[0x14];
} Mot;                             /* 0x18 */

extern Obj *D_274DB4[];
extern Node *D_274DD4[];
extern Mot D_FF980008[];
extern void F_53E74(int, int, Node *, int);
extern void F_52A98(Node *, Node *);
extern void F_53C64(Obj *, unsigned short);

void F_73EB0(Arg *a)
{
    int f = a->w0;
    int *p = a->w24;
    int *q = a->w4;
    unsigned short *h = a->h64;
    int mask = 1;
    int i;

    for (i = 0; i < 8; i++, h++, q++, p++, mask <<= 1) {
        Obj *o = D_274DB4[i];

        if (f & mask) {
            unsigned short n;
            Mot *m = &D_FF980008[*h];

            n = *m[-1].p0;
            o->w0 = 1;
            o->s1E = 1;
            o->w10 = *p;
            o->w18 = *q;
            o->h1C = *h;
            o->s20 = n;
            F_53E74(0, 4, D_274DD4[i], o->w10);
            F_52A98(D_274DD4[i], 0);
            F_53C64(o, *h);
        } else
            o->w0 = 0;
    }
}
