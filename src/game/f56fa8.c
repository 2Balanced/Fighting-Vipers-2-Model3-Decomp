/* FUNC 0x56FA8 0x280 */
/* Weapon trails of one player: moves the two rows of points that F_56D78 set up along with their bones and writes
   the last 17 steps into the strip's vertex buffer. `out` is used for the call arguments too: that is what puts it
   first in register allocation (r8). */
typedef struct {
    int w0;                        /* 0x0 */
    unsigned char b4;              /* 0x4 */
    unsigned char b5;              /* 0x5 */
    unsigned char b6[2];           /* 0x6 */
    float f8[3];                   /* 0x8 */
    float f14[3];                  /* 0x14 */
    float pts[2][34][3];           /* 0x20 */
} Rec;                             /* 0x350 */

typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
    char pad9[0x44 - 9];
    int w44;                       /* 0x44 */
    char pad48[0x6338 - 0x48];
    float m6338[28][12];           /* 0x6338 */
    float m6878[28][12];           /* 0x6878 */
} Player;

typedef struct {
    char pad0[0x40];
    float *out;                    /* 0x40 */
    char pad44[0xA0 - 0x44];
} Strip;                           /* 0xA0 */

register Player *cur asm("r12");

extern Rec D_407368[][11];
extern Strip D_4065A8[][11];
extern int D_591D14;
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *);
extern void transform_point_store(float *, float, float, float);
extern void ramobj_add();

void F_56FA8(Player *p)
{
    int id, i, j, k, n;
    Rec *r;
    float *out;
    float (*m1)[12], (*m2)[12];
    float v[3];

    mtx_push();
    id = p->b8;
    m1 = p->m6338;
    m2 = p->m6878;
    for (i = 0; i < 11; i++) {
        r = &D_407368[id][i];
        if (r->w0 == 0)
            continue;
        if (!(D_591D14 & 0x4000000)) {
            if (++r->b4 >= r->b5) {
                r->w0 = 0;
                continue;
            }
        }
        mtx_load(m2[r->b6[0]]);
        out = r->pts[0][cur->w44 * 2];
        transform_point_store(out, r->f8[0], r->f8[1], r->f8[2]);
        mtx_load(m1[r->b6[0]]);
        out = r->pts[0][cur->w44 * 2 + 1];
        transform_point_store(out, r->f8[0], r->f8[1], r->f8[2]);
        mtx_load(m2[r->b6[1]]);
        out = r->pts[1][cur->w44 * 2];
        transform_point_store(out, r->f14[0], r->f14[1], r->f14[2]);
        mtx_load(m1[r->b6[1]]);
        out = r->pts[1][cur->w44 * 2 + 1];
        transform_point_store(out, r->f14[0], r->f14[1], r->f14[2]);
        out = D_4065A8[id][i].out;
        n = cur->w44 * 2 + 1;
        for (j = 0; j < 17; j++) {
            for (k = 0; k < 3; k++) {
                out[(j * 2) * 3 + k] = r->pts[0][n][k];
                out[(j * 2 + 1) * 3 + k] = r->pts[1][n][k];
            }
            n--;
            n = n >= 0 ? n : 33;
        }
        ramobj_add(&D_4065A8[id][i]);
    }
    mtx_pop();
}
