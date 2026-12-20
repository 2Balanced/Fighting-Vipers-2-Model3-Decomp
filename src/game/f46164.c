/* FUNC 0x46164 0x360 */
/* RODATA 0xA1688 */
/* DATA 0x2748E0 */
typedef struct {
    char pad0[0x44];
    float f44, f48;                /* 0x44 */
    char pad4C[0x6C - 0x4C];
    float f6C, f70, f74;           /* 0x6C */
    char pad78[0x84 - 0x78];
    int w84;                       /* 0x84 */
    char pad88[0xC4 - 0x88];
    int wC4;                       /* 0xC4 */
    char padC8[0xD7 - 0xC8];
    unsigned char bD7;             /* 0xD7 */
} Obj;

typedef struct {
    char pad0[0x6C];
    int w6C, w70;                  /* 0x6C */
    char pad74[0x90 - 0x74];
    float f90;                     /* 0x90 */
    char pad94[0xDD8 - 0x94];
    float fDD8, fDDC, fDE0;        /* 0xDD8 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

float D_2748E0 = 0.65;
float D_2748E4 = 0.5;
float D_2748E8 = 0.4;
float D_2748EC = 0.3;
float D_2748F0 = 0.5;
float D_2748F4 = 0.6;
float D_2748F8 = 0.7;
float D_2748FC = 0.75;
float D_274900 = 0;
float D_274904 = 1.8;
float D_274908 = 0.5;
float D_27490C = 0.3;
float D_274910 = 0.7;
float D_274914 = 0.6;
float D_274918 = 0.3;

void F_46164(void)
{
    float zero = 0;
    float k, v, p, q, d;
    int a, b, both, any, n;

    k = cur->f74;
    if (k == zero)
        return;
    a = g->w6C;
    b = g2->w6C;
    both = a & b;
    any = a | b;
    if (!((g->w70 | g2->w70) & 0x100) && (any & 0x3000)) {
        if ((any & 0x3000) == 0x3000)
            cur->wC4 = 0xC;
        return;
    }
    n = cur->w84;
    if (cur->wC4 > 0) {
        if (any & 0x8000000) {
            cur->wC4 = 0;
        } else if (!(both & 0x20000)) {
            cur->wC4 = 0;
        } else {
            cur->wC4--;
            v = 0.05f;
        }
    } else if (n > 15) {
        v = D_2748E0;
    } else if (n > 10) {
        v = D_2748E4;
    } else if (n > 5) {
        v = D_2748E8;
    } else {
        v = D_2748EC;
    }
    q = v;
    p = q;
    if ((any & 0x8200) == 0x8200) {
        if (any & 0x880000) {
            if ((a & 0x200) && (b & 0x8000)) {
                p = D_27490C;
                q = zero;
            } else {
                q = D_27490C;
                p = zero;
            }
            cur->f6C = zero;
            cur->f70 = zero;
            g->fDD8 = zero;
            g->fDE0 = zero;
            g2->fDD8 = zero;
            g2->fDE0 = zero;
            g->fDDC = p * k;
            g2->fDDC = q * k;
            return;
        }
        if ((a & 0x200) && (b & 0x8000)) {
            q = zero;
            p *= D_274908;
        } else {
            p = zero;
            q *= D_274908;
        }
    } else if (any & 0x8000) {
        if (both & 0x8000) {
            p = q;
        } else if (a & 0x8000) {
            p = q * D_274900;
            q = q * D_274904;
        } else {
            q *= D_274900;
            p *= D_274904;
        }
    } else if (any & 0x800000) {
        if (g->f90 < D_274914 && !((a ^ b) & 0x8080000)) {
            cur->bD7++;
            q = D_274910;
            p = q;
        } else if (both & 0x800000) {
            q *= D_2748F8;
            p *= D_2748F8;
        } else if (a & 0x800000) {
            p *= D_2748F0;
            q *= D_2748F4;
        } else {
            q *= D_2748F0;
            p *= D_2748F4;
        }
    }
    if (g->f90 < D_274918 && !(any & 0x8080000)) {
        d = D_274918 * 0.5;
        cur->f6C = 0.9999f;
        cur->f70 = -0.9999f;
        g->fDD8 = cur->f44 * d;
        g->fDE0 = cur->f48 * d;
        g2->fDD8 = -cur->f44 * d;
        g2->fDE0 = -cur->f48 * d;
        return;
    }
    cur->f6C = p;
    cur->f70 = q;
    g->fDD8 = cur->f44 * p * k;
    g->fDE0 = cur->f48 * p * k;
    q = -q;
    g2->fDD8 = cur->f44 * q * k;
    g2->fDE0 = cur->f48 * q * k;
}
