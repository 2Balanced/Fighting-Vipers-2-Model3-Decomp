/* FUNC 0x58884 0x140 */
typedef struct {
    float x, y, z;
} Vec3;

typedef struct {
    short type;                    /* 0x0 */
    short bone;                    /* 0x2 */
    float v[6];                    /* 0x4 */
} Shape;                           /* 0x1C */

typedef struct {
    char pad0[0x6338];
    float m6338[28][12];           /* 0x6338 */
} Player;

extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern int F_589C4(float, float, float, void *, Vec3 *);
extern int F_58AA4(float, float, float, void *, Vec3 *);
extern int F_58B2C(float, float, float, void *, Vec3 *);
extern int F_58BB4(float, float, float, void *, Vec3 *);

int F_58884(Player *p, float x, float y, float z, Shape *s, Vec3 *v)
{
    int n = 0;
    float (*m)[12];

    v->x = x;
    v->y = y;
    v->z = z;
    mtx_push();
    m = p->m6338;
    for (; s->type != 4; s++) {
        mtx_load(m[s->bone]);
        switch (s->type) {
        case 0:
            n += F_589C4(v->x, v->y, v->z, s->v, v);
            break;
        case 1:
            n += F_58AA4(v->x, v->y, v->z, s->v, v);
            break;
        case 2:
            n += F_58B2C(v->x, v->y, v->z, s->v, v);
            break;
        case 3:
            n += F_58BB4(v->x, v->y, v->z, s->v, v);
            break;
        }
    }
    mtx_pop();
    return n;
}
