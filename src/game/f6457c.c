/* FUNC 0x6457C 0x104 */

typedef struct {
    char pad0[0x54];
    int w54;                       /* 0x54 */
    char pad58[8];
    int w60;                       /* 0x60 */
    char pad64[4];
    short h68;                     /* 0x68 */
    char pad6A[0x91 - 0x6A];
    unsigned char b91;             /* 0x91 */
    signed char b92; /* 0x92 */
    unsigned char b93;             /* 0x93 */
} Obj;

typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");

extern void F_64694(int, unsigned char *);
extern void F_64680(unsigned char, signed char);
extern void F_64548(void);

void F_6457C(void)
{
    int f = cur->w60;
    unsigned char a = cur->b91;
    signed char b = cur->b92;
    unsigned char c = cur->b93;
    unsigned char out[2];
    short t;
    int n;

    if (!(f & 6)) {
        F_64548();
        return;
    }
    if (f & 0x20) {
        if (g->bB8 == 0xC) {
            if (cur->b91 != 0) {
                F_64680(0, 1);
                return;
            }
        } else {
            if (cur->w54 & 1) {
                F_64680(0, 1);
                return;
            }
        }
        f &= ~0x20;
        f |= 2;
    }
    if (f & 2) {
        n = b;
        f &= ~2;
        f |= 4;
        t = cur->h68;
        cur->w60 = f;
        if (t == 0 || t > 0x2AB)
            cur->h68 = 1;
    } else {
        if (c != 0) {
            F_64680(a, c);
            return;
        }
        n = b + 1;
        cur->b92 = n;
    }
    F_64694(n, out);
    if (cur->w60 & 8) {
        F_64548();
        return;
    }
    F_64680(out[0], out[1]);
}
