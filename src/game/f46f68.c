/* FUNC 0x46F68 0x3E8 */
/* RODATA 0xA16C8 */
typedef struct {
    float x, y, z;                 /* 0x0 */
} Vec;

typedef struct {
    char pad0[0xC];
    unsigned short sC;             /* 0xC */
    char padE[0x1C - 0xE];
    float f1C, f20, f24;           /* 0x1C */
    char pad28[0x50 - 0x28];
    int w50;                       /* 0x50 */
    char pad54[0x66 - 0x54];
    short s66;                     /* 0x66 */
    char pad68[0x6C - 0x68];
    unsigned int w6C, w70;         /* 0x6C */
    int w74;                       /* 0x74 */
    char pad78[0x98 - 0x78];
    float f98;                     /* 0x98 */
    char pad9C[0xB2 - 0x9C];
    unsigned short sB2;            /* 0xB2 */
    char padB4[0x108 - 0xB4];
    float f108, f10C, f110;        /* 0x108 */
    char pad114[0xE34 - 0x114];
    float fE34;                    /* 0xE34 */
    char padE38[0xE8C - 0xE38];
    unsigned int wE8C, wE90, wE94, wE98;    /* 0xE8C */
    char padE9C[0xEAC - 0xE9C];
    unsigned int wEAC;             /* 0xEAC */
    char padEB0[0xEEC - 0xEB0];
    short sEEC;                    /* 0xEEC */
    char padEEE[0xEFB - 0xEEE];
    unsigned char bEFB;            /* 0xEFB */
    char padEFC[0x19E0 - 0xEFC];
    unsigned int w19E0;            /* 0x19E0 */
    char pad19E4[0x5DD2 - 0x19E4];
    unsigned char b5DD2;           /* 0x5DD2 */
} Player;

typedef struct {
    char pad0[0x98];
    float f98[4];                  /* 0x98 */
    char padA8[0xC0 - 0xA8];
    unsigned int wC0;              /* 0xC0 */
} Obj;

register Obj *cur asm("r12");

extern float D_581400;
extern const Vec D_A1780[4];
extern float rsqrt_step2(float, float, float);
extern float cos_angle(int), sin_angle(int);

void F_46F68(float *v)
{
    v[0] = 0.0f;
    v[1] = 0.0f;
    v[2] = 0.0f;
}

void F_46F84(Player *p, Player *q)
{
    float zero = 0;
    float x, z, d, t, u;
    float *out;
    const Vec *n;
    int mask, done, bit;
    int i, k, a;

    mask = p->wE90;
    done = 0;
    p->wE94 = 0;
    if (mask == 0)
        return;
    if (!(p->w6C & 0x8000000)) {
        p->f1C = zero;
        p->f24 = zero;
        p->f108 = zero;
        p->f110 = zero;
    }
    if (p->s66 > 0) {
        x = p->f1C;
        z = p->f24;
        d = x * x + z * z;
        out = cur->f98;
        n = D_A1780;
        if (d > 0.0) {
            t = rsqrt_step2(d, 0.5f, 1.5f);
            x = x * t;
            z = z * t;
        } else {
            x = sin_angle(p->sB2);
            z = -cos_angle(p->sB2);
        }
        for (i = 0, bit = 1; i < 4; i++, n++, out++, bit <<= 1) {
            if (mask & bit) {
                u = __builtin_fabs(n->x * x + n->z * z);
                if (u != 0.0)
                    *out = u;
                if (u < 0.5) {
                    mask &= ~bit;
                    done |= bit;
                    k = p->b5DD2;
                    if (p->s66 > 0 && (k == 5 || k == 0xB)) {
                        if (done & 5)
                            p->f24 = -p->f24;
                        else
                            p->f1C = -p->f1C;
                    }
                }
            }
        }
        p->wE90 = mask;
        p->wE94 = done;
        if (mask == 0)
            return;
    } else if (p->fE34 > D_581400 + 0.2 && p->s66 <= 0 && mask != 0 && !(p->w6C & 0x1000) && p->f1C != zero) {
        p->bEFB |= 1;
    }
    if (p->bEFB != 0)
        return;
    if (!(p->w6C & 0x88000000) && p->w74 >= 0)
        return;
    if (!(p->w70 & 4))
        return;
    k = p->b5DD2;
    if (p->s66 <= 0 && q->s66 > 0 && (k == 5 || k == 0xB)) {
        cur->wC0 |= p->wE98;
        return;
    }
    p->f1C = zero;
    p->f24 = zero;
    p->f108 = zero;
    p->f110 = zero;
    p->wEAC = p->wE8C;
    if (p->w6C & 0x100) {
        if (p->f98 > 0.95) {
            a = 0x9E;
        } else {
            a = 0x370;
            if (!(p->w19E0 & 0x100))
                p->sC -= 0x8000;
        }
    } else {
        if (p->f98 > 0.95)
            a = 0x9E;
        else
            a = p->sEEC;
    }
    a += 0x2C000000;
    p->w50 = a;
}
