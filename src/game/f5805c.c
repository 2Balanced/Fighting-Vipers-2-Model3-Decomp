/* FUNC 0x5805C 0x680 */
/* RODATA 0xB0EC0 */
/* DATA 0x276B00 */
typedef struct {
    float x, y, z;
} Vec3;

typedef struct {
    char pad0[0x10];
    float *p10;                    /* 0x10 */
    float *p14;                    /* 0x14 */
} Link;

typedef struct {
    char pad0[0x28];
    short s28;                     /* 0x28 */
    char pad2A[0x3C - 0x2A];
    float *p3C, *p40;              /* 0x3C */
    char pad44[0x54 - 0x44];
    Link *p54;                     /* 0x54 */
    char pad58[0x88 - 0x58];
    short s88, s8A;                /* 0x88 */
} Chain;

typedef struct {
    short type;                    /* 0x0 */
    short bone;                    /* 0x2 */
    float v[6];                    /* 0x4 */
} Shape;                           /* 0x1C */

typedef struct {
    char pad0[2];
    unsigned char b2, b3;          /* 0x2 */
    float f4, f8, fC, f10;         /* 0x4 */
    Shape *p14;                    /* 0x14 */
} Sel;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
    char pad9[0x10 - 9];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0x1A90 - 0x1C];
    int w1A90;                     /* 0x1A90 */
    char pad1A94[0x6338 - 0x1A94];
    float m6338[28][12];           /* 0x6338 */
} Player;

typedef struct {
    char pad0[0x44];
    float f44, f48, f4C;           /* 0x44 */
} Wind;

typedef struct {
    int w0;
} Obj;

register Obj *cur asm("r12");
register Player *g asm("r14"), *g2 asm("r15");

extern int D_591D14;
extern float D_5813E8;
extern Wind *D_75130;
extern float D_421C48[2][0x1000], D_429C48[2][0x1000];
extern void ramobj_add();
extern void F_586DC(Player *, Chain *, Sel *);
extern float F_44860(float, float);
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_point_to(float *, float, float, float);
extern void mtx_vec_to(Vec3 *, float, float, float);
extern float rsqrt_fast(float);
extern float F_587C8(Vec3 *, float, float, float, float, float, float, float);
extern int F_58884(Player *, float, float, float, Shape *, Vec3 *);

float D_276B00 = 0;
float D_276B04 = 0;
float D_276B08 = 0;
float D_276B0C = 0;

void F_5805C(Player *p, Chain *s, Sel *c)
{
    Vec3 v;
    int i, j, n, m;
    float rest, damp, stiff, grav, lim, ground;
    float x, y, z, wx, wy, wz, t;
    float *len, *nrm, *force, *next;
    float *src, *d, *vel, *prev, *row;
    signed char no;
    float (*mt)[12];
    int hit;

    if (cur->w0 < 0 && (D_591D14 & 0x4000000)) {
        ramobj_add(s);
        return;
    }
    if (s->s28 == 0)
        return;
    if ((p->w0 & ~p->w1A90 & 0x1000000) || (cur->w0 & 4))
        F_586DC(p, s, c);
    no = p->b8;
    len = s->p54->p10;
    nrm = s->p54->p14;
    ground = F_44860(p->f10, p->f18);
    stiff = c->f4;
    damp = c->f8;
    grav = c->fC;
    lim = c->f10;
    stiff += D_276B00;
    damp += D_276B04;
    grav += D_276B08;
    lim += D_276B0C;
    mtx_push();
    mt = p->m6338;
    mtx_load(mt[c->b2]);
    vel = D_421C48[no];
    force = D_429C48[no];
    n = s->s88;
    m = s->s8A;
    src = s->p3C;
    d = s->p40;
    prev = d;
    for (i = 0; i < n; i++) {
        mtx_point_to(d, src[0], src[1], src[2]);
        src += 3;
        d += 3;
        vel += 3;
        force += 3;
    }
    next = force + n * 3;
    for (i = 1; i < m; i++) {
        row = d;
        for (j = 0; j < n; j++) {
            x = d[0] - prev[0];
            y = d[1] - prev[1];
            z = d[2] - prev[2];
            t = (float)__builtin_fabs(y) * rsqrt_fast(x * x + y * y + z * z);
            rest = *len++;
            wx = D_75130->f44 * t;
            wy = D_75130->f48 * t;
            wz = D_75130->f4C * t;
            *force++ = D_5813E8 * x * t / rest;
            *force++ = D_5813E8 * y * t / rest;
            *force++ = D_5813E8 * z * t / rest;
            x = d[0] + vel[0];
            y = d[1] + vel[1] - D_5813E8;
            z = d[2] + vel[2];
            mtx_vec_to(&v, *nrm++ * stiff, *nrm++ * stiff, *nrm++ * stiff);
            x += v.x;
            y += v.y;
            z += v.z;
            y -= grav;
            if (i != m - 1) {
                x += *next++;
                y += *next++;
                z += *next++;
            }
            x += wx;
            y += wy;
            z += wz;
            if (j != n - 1) {
                F_587C8(&v, x, y, z, d[3], d[4], d[5], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            } else if (c->b3 != 0) {
                F_587C8(&v, x, y, z, row[0], row[1], row[2], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            }
            if (j != 0) {
                F_587C8(&v, x, y, z, d[-3], d[-2], d[-1], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            } else if (c->b3 != 0) {
                F_587C8(&v, x, y, z, d[(n - 1) * 3], d[(n - 1) * 3 + 1], d[(n - 1) * 3 + 2], lim);
                x = v.x;
                y = v.y;
                z = v.z;
            }
            F_587C8(&v, x, y, z, prev[0], prev[1], prev[2], rest);
            x = v.x;
            y = v.y;
            z = v.z;
            F_58884(p, x, y, z, c->p14, &v);
            x = v.x;
            y = v.y;
            z = v.z;
            hit = 0;
            if (y < ground) {
                y = ground;
                hit = 1;
            }
            if (hit == 0) {
                vel[0] = (x - d[0]) * damp;
                vel[1] = (y - d[1]) * damp;
                vel[2] = (z - d[2]) * damp;
            } else {
                vel[0] = 0;
                vel[1] = (y - d[1]) * damp;
                vel[2] = 0;
            }
            d[0] = x;
            d[1] = y;
            d[2] = z;
            prev += 3;
            d += 3;
            vel += 3;
        }
    }
    ramobj_add(s);
    mtx_pop();
}
