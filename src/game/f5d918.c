/* FUNC 0x5D918 0x24C */
typedef struct {
    short l, r;                    /* 0x0 */
} Pos;

extern unsigned char D_279641;
extern Pos D_279642;
extern unsigned short D_580D50;
extern int D_5819F8;
extern void F_3BE94(short w, short h, short x, short y, short f);
extern void F_3BDB8(int n, short x, short y, short mode);
extern void F_5DBA8(unsigned short n, short x);

int F_5D918(unsigned short a, unsigned short b)
{
    F_3BE94(0x3E, 2, 0, 1, 0);
    switch (D_279641) {
    case 0:
        if (a)
            F_5DBA8(a, D_279642.l);
        if (b)
            F_5DBA8(b, D_279642.r);
        D_279642.l++;
        D_279642.r--;
        if (D_279642.l > 6) {
            D_279642.l = 6;
            D_279642.r = 0x24;
            D_580D50 = 0;
            D_279641++;
        }
        break;
    case 1:
        if ((D_5819F8 & 0x1F) <= 0x18) {
            if (a)
                F_5DBA8(a, D_279642.l);
            if (b)
                F_5DBA8(b, D_279642.r);
        } else {
            F_3BDB8(0x97, 6, 1, 0);
            F_3BDB8(0x97, 0x24, 1, 0);
        }
        if (++D_580D50 > 0x80) {
            D_580D50 = 0;
            D_279641++;
        }
        break;
    case 2:
        if (a)
            F_5DBA8(a, D_279642.l);
        if (b)
            F_5DBA8(b, D_279642.r);
        D_279642.l--;
        D_279642.r++;
        if (D_279642.r > 0x42) {
            D_279642.l = -0x18;
            D_279642.r = 0x42;
            D_279641++;
        }
        break;
    }
    if (D_279641 == 3) {
        D_279641 = 0;
        return 1;
    }
    return 0;
}
