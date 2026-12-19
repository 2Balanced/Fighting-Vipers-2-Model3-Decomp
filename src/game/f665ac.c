/* FUNC 0x665AC 0x160 */
/* RODATA 0xB1E8C */
typedef struct {
    short s0;                      /* 0x0 */
    short s2;                      /* 0x2 */
    int w4;                        /* 0x4 */
} Ent;                             /* 0x8 */

extern Ent D_27981C[];
extern int D_581738, D_581950, D_5819F8;
extern unsigned char D_2797A8;
extern void F_1FC0(void), F_201C(void), F_213C(void);
extern void F_2610(float, float, float);
extern void F_81F4(int), F_8238(int), F_6B3C(int);

void F_665AC(void)
{
    int v = D_581950;
    unsigned char i;
    short t;
    Ent *e;

    if (D_2797A8 | (D_581738 & 0x20000000)) {
        if (!(v & 0x10000))
            F_6B3C(0x8CA);
        F_1FC0();
        F_213C();
        F_2610(-4.2f, 0.0f, 10.6f);
        F_81F4(-0x160B);
        t = (D_5819F8 & 0x3FF) - 0x200;
        t = abs(t);
        F_8238((t - 0x100) << 3);
        if (!(v & 0x1000))
            F_6B3C(0x793);
        F_201C();
    }
    if (D_2797A8 | (D_581738 & 0x80000000))
    {
        if (v & 0x4000)
            F_6B3C(0x7C2);
        else
            F_6B3C(0x7A2);
    }
    for (i = 0, e = D_27981C; i < 14; i++, e++) {
        if (v & e->w4) {
            if (e->s2 > 0)
                F_6B3C(e->s2);
        } else
            F_6B3C(e->s0);
    }
}
