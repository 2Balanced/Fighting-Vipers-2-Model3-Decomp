/* FUNC 0x53F94 0x130 */
typedef struct {
    float t;                       /* 0x0 */
    float x, y, z;                 /* 0x4 */
} Vec;                             /* 0x10 */

typedef struct {
    char pad0[0x18];
    int cnt[6];                    /* 0x18 */
    char pad30[0x48 - 0x30];
    Vec *out[6];                   /* 0x48 */
    char pad60[0xA4 - 0x60];
} Node;                            /* 0xA4 */

extern unsigned short *D_580CFC;
extern void F_540C4(int *, Vec **, int);

void F_53F94(int base, int n, Node *p)
{
    int i, f;

    for (i = 0; i < n; i++, p++) {
        if (*D_580CFC == i + base) {
            f = D_580CFC[1];
            D_580CFC += 2;
            F_540C4(&p->cnt[0], &p->out[0], f & 0x100);
            F_540C4(&p->cnt[1], &p->out[1], f & 0x80);
            F_540C4(&p->cnt[2], &p->out[2], f & 0x40);
            F_540C4(&p->cnt[3], &p->out[3], f & 0x20);
            F_540C4(&p->cnt[4], &p->out[4], f & 0x10);
            F_540C4(&p->cnt[5], &p->out[5], f & 8);
        } else {
            p->out[0] = 0;
            p->out[1] = 0;
            p->out[2] = 0;
            p->out[3] = 0;
            p->out[4] = 0;
            p->out[5] = 0;
        }
    }
}
