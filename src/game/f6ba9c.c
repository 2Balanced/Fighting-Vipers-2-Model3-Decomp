/* FUNC 0x6BA9C 0x240 */
/* RODATA 0xB25F0 */
typedef struct {
    float *key;                    /* 0x0 */
    int *n;                        /* 0x4 */
} Track;                           /* 0x8 */

typedef struct {
    char pad0[0x3CC];
    float pos[3];                  /* 0x3CC */
    float at[3];                   /* 0x3D8 */
    char pad3E4[4];
    short s3E8, s3EA;              /* 0x3E8 */
} Cam;

extern Cam *D_7515C;
extern float F_55778(float *p, int n, float x), F_6BF1C(float *p, int n, float x);

void F_6BA9C(Track *t, short frame)
{
    float pos[3], at[3];
    float x, k;
    int a, b;
    Cam *c;

    x = (float)frame / 30.0;
    k = 0.1f;
    pos[0] = F_55778(t[0].key, *t[0].n, x);
    pos[1] = F_55778(t[1].key, *t[1].n, x);
    pos[2] = F_55778(t[2].key, *t[2].n, x);
    at[0] = F_55778(t[3].key, *t[3].n, x);
    at[1] = F_55778(t[4].key, *t[4].n, x);
    at[2] = F_55778(t[5].key, *t[5].n, x);
    a = F_6BF1C(t[6].key, *t[6].n, x) * 65536.0f / 360.0;
    b = F_6BF1C(t[7].key, *t[7].n, x) * 65536.0f / 360.0;
    c = D_7515C;
    c->pos[0] = pos[0] * k;
    c->pos[1] = pos[1] * k;
    c->pos[2] = pos[2] * k;
    c->at[0] = at[0] * k;
    c->at[1] = at[1] * k;
    c->at[2] = at[2] * k;
    c->s3E8 = a;
    c->s3EA = b;
}
