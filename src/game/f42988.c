/* FUNC 0x42988 0x1F0 */
typedef struct {
    char pad0[0x6C];
    int w6C;                       /* 0x6C */
    int w70;                       /* 0x70 */
    char pad74[0x19E0 - 0x74];
    int w19E0;                     /* 0x19E0 */
    char pad19E4[0x1A75 - 0x19E4];
    unsigned char b1A75;           /* 0x1A75 */
    char pad1A76[0x1AE8 - 0x1A76];
    int w1AE8, w1AEC;              /* 0x1AE8 */
    char pad1AF0[0x5DF8 - 0x1AF0];
    int w5DF8;                     /* 0x5DF8 */
    char pad5DFC[0x6072 - 0x5DFC];
    short s6072;                   /* 0x6072 */
} Player;

register Player *g asm("r14");
register Player *g2 asm("r15");

extern void F_42B78(signed char);

void F_42988(void)
{
    int a, b, c;

    g->s6072 = 0;
    if (g->w5DF8 & 1)
        return;
    a = g->w6C;
    b = g->w70;
    c = g2->w1AE8;
    if (g->w19E0 & 0x10000) {
        F_42B78(5);
    } else if (g->w5DF8 & 4) {
        F_42B78(9);
    } else if (b & 0x1000) {
        F_42B78(7);
    } else if ((a & 0x800000) && g->b1A75 == 4) {
        F_42B78(6);
    } else {
        if (a & 0x8000)
            if (a & 0x10000)
                return;
        if (a & 0x23200)
            return;
        if (b & 0x40000)
            return;
        if (a & 0x4000) {
        if (!(c & 0x8080000))
            F_42B78(1);
    } else if (b & 0x20) {
        if (g->w19E0 & 0x800000) {
            if (a & 0x800000)
                F_42B78(8);
        } else
            F_42B78(0);
    } else if (a & 0x40000) {
        F_42B78(0);
    } else {
        if (g2->w1AEC & 0x20) {
            if (g->w19E0 & 0x800000) {
                if (b & 0x8000)
                    F_42B78(8);
                return;
            }
            if (c & 0x20000000) {
                F_42B78(0);
                return;
            }
        }
        if (a & 0x2000) {
            if (a & 0x40000000)
                F_42B78(3);
        } else if (a & 0x20000000) {
            if (!(g->w19E0 & 0x800000))
                F_42B78(0);
        } else if (a & 0x200008) {
            F_42B78(1);
        } else if ((a & 0x8080000) == 0x80000) {
            F_42B78(1);
        } else if ((a & 0x8020000) == 0x8020000) {
            F_42B78(0);
        } else if ((a & 0x40000000) && !(c & 0x10000) && (a & 0x800000)) {
            if (c & 0x24000)
                F_42B78(0);
            else
                F_42B78(8);
        }
        }
    }
}
