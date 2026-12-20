/* FUNC 0x6A360 0x46C */
/* DATA 0x279BFC */
typedef struct {
    unsigned short *big, *small;   /* 0x0 */
    short code;                    /* 0x8 */
} Letter;                          /* 0xC */

typedef struct {
    int w0, w4, w8, wC;            /* 0x0 */
} Pad;                             /* 0x10 */

extern const Letter D_B22B0[];
extern signed char D_580B48, D_580B49, D_580B4C[];
extern unsigned char D_58145A, D_5818F5;
extern Pad D_3179CC[];
extern int D_580B64, D_58FD54;
extern void F_3B59C(void), F_6AC34(void), F_6A924(void);
extern void F_3BC18();

extern unsigned short D_19E218[];
extern unsigned short D_19E26C[];

unsigned short *D_279BFC[] = {D_19E218, D_19E26C};

void F_6A360(void)
{
    int pad = D_58145A != 1;
    int lo = 0, hi = 0, b;

    D_580B49 = 0;
    if (D_3179CC[pad].w4 & 0x400)
        D_580B49 = 1;
    else if (D_3179CC[pad].w4 & 0x800)
        D_580B49 = -1;
    if (D_580B49 != 0)
        D_580B4C[D_580B48] += D_580B49;
    switch (D_580B48) {
    case 0:
        lo = 0;
        hi = 0x28;
        break;
    case 1:
    case 2:
        lo = 0;
        hi = 0x29;
        break;
    case 3:
        lo = 0;
        hi = 1;
        break;
    }
    if (D_580B4C[D_580B48] < lo)
        D_580B4C[D_580B48] = hi;
    if (D_580B4C[D_580B48] > hi)
        D_580B4C[D_580B48] = lo;
    F_3B59C();
    F_6AC34();
    switch (D_580B48) {
    case 0:
        F_3BC18(D_B22B0[D_580B4C[0]].big, 0xA, 5, 0x12, 0);
        break;
    case 1:
        F_3BC18(D_B22B0[D_580B4C[0]].small, 0x15, 5, 0x12, 0);
        F_3BC18(D_B22B0[D_580B4C[1]].big, 0xA, 0x15, 0x12, 0);
        break;
    case 2:
        F_3BC18(D_B22B0[D_580B4C[0]].small, 0x15, 5, 0x12, 0);
        F_3BC18(D_B22B0[D_580B4C[1]].small, 0x15, 0x15, 0x12, 0);
        F_3BC18(D_B22B0[D_580B4C[2]].big, 0xA, 0x25, 0x12, 0);
        break;
    case 3:
        F_3BC18(D_B22B0[D_580B4C[0]].small, 0x15, 5, 0x12, 0);
        F_3BC18(D_B22B0[D_580B4C[1]].small, 0x15, 0x15, 0x12, 0);
        F_3BC18(D_B22B0[D_580B4C[2]].small, 0x15, 0x25, 0x12, 0);
        F_3BC18(D_279BFC[D_580B4C[3]], 0xA, 0x35, 0x16, 0);
        break;
    }
    b = D_3179CC[pad].w8;
    if (b & 0xE0) {
        if (D_580B48 == 3) {
            if (D_580B4C[D_580B48] == 0) {
                F_6A924();
                return;
            }
            D_580B48 = 2;
        } else {
            switch (D_B22B0[D_580B4C[D_580B48]].code) {
            case 0x40:
                F_6A924();
                return;
            case 0x3C:
                D_580B48--;
                break;
            default:
                D_580B48++;
                D_580B4C[D_580B48] = D_580B4C[D_580B48 - 1];
                if (D_580B48 == 3)
                    D_580B4C[3] = 0;
                break;
            }
        }
        if (!(D_580B64 & 8))
            D_5818F5 = 3;
    } else if (b & 0x10) {
        if (D_580B48 > 0)
            D_580B48--;
    }
    if (D_58FD54 == 0x80)
        F_6A924();
}
