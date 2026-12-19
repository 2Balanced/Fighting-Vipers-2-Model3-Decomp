/* FUNC 0x64694 0xC8 */
typedef struct {
    char pad0[0x60];
    int w60;                       /* 0x60 */
    short *p64;                    /* 0x64 */
    short h68;                     /* 0x68 */
    char pad6A[0x6E - 0x6A];
    short h6E;                     /* 0x6E */
    char pad70[0x92 - 0x70];
    unsigned char b92;             /* 0x92 */
} Obj;

register Obj *cur asm("r12");

extern unsigned char *D_83188[];
extern unsigned char *D_83C38[];

void F_64694(signed char i, unsigned char *out)
{
    unsigned char a, b;
    short v;
    short n;
    short *p;

    if (i > 15) {
        cur->w60 |= 8;
        return;
    }
    n = cur->h68;
    a = D_83188[n][i];
    b = D_83C38[n][i];
    if (a == 0xFF || b == 0) {
        if (!(cur->w60 & 0x10)) {
            cur->w60 |= 8;
            return;
        }
        cur->h6E++;
        cur->b92 = 0;
        cur->w60 |= 0x20;
        if (cur->h6E > 3) {
            cur->w60 |= 8;
            return;
        }
        p = cur->p64;
        v = p[cur->h6E];
        if (v == 0) {
            cur->w60 |= 8;
            return;
        }
        cur->h68 = v;
        a = 0;
        b = 1;
    }
    out[0] = a;
    out[1] = b;
}
