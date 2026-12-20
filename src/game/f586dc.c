/* FUNC 0x586DC 0xEC */
typedef struct { float x, y, z; } Vec3;

typedef struct {
    char pad0[0x3C];
    Vec3 *src;                     /* 0x3C */
    Vec3 *dst;                     /* 0x40 */
    char pad44[0x88 - 0x44];
    short n;                       /* 0x88 */
    short m;                       /* 0x8A */
} Mesh;

typedef struct {
    char pad0[2];
    unsigned char b2;              /* 0x2 */
} Sel;

typedef struct { char pad0[0x30]; } Mat;

typedef struct {
    char pad0[0x6338];
    Mat mat[1];                    /* 0x6338 */
} Work;

register struct { unsigned int w0; } *cur asm("r12");

extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_load(void *);
extern void mtx_point_to(Vec3 *, float, float, float);

void F_586DC(Work *w, Mesh *s, Sel *c)
{
    Vec3 *p, *d;
    int i, j, m, n;
    Mat *mt;
    Vec3 v;                        /* unused: it only sizes the frame (0x40) */

    mtx_push();
    mt = w->mat;
    mtx_load(&mt[c->b2]);
    m = s->m;
    p = s->src;
    d = s->dst;
    n = s->n;
    for (i = 0; i < m; i++) {
        for (j = 0; j < n; j++) {
            mtx_point_to(d, p->x, p->y, p->z);
            p++;
            d++;
        }
    }
    mtx_pop();
    cur->w0 &= ~4;
}
