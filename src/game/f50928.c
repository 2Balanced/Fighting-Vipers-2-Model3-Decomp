/* FUNC 0x50928 0x414 */
/* RODATA 0xA2380 */
/* DATA 0x274A10 */
typedef struct {
    float f0;                      /* 0x0 */
    unsigned int w4;               /* 0x4 */
    short s8, sA;                  /* 0x8 */
} Arg;

typedef struct {
    unsigned short *len;           /* 0x0 */
    char pad4[0x18 - 0x4];
} Mot;                             /* 0x18 */

typedef struct {
    char pad0[0x58];
    float f58;                     /* 0x58 */
    char pad5C[0x5E - 0x5C];
    short s5E;                     /* 0x5E */
} Player;

register Player *g asm("r14");

extern Mot D_FF980008[];
extern int D_274A14, D_3179D0, D_3179D4;
extern float D_274A18;
extern void F_41444(void), F_53484(void);
extern void F_507F0(Arg *);

unsigned int D_274A10 = 0;

void F_50928(Arg *a, Arg *b, void (*fn)(void))
{
    Mot *m = &D_FF980008[a->w4];

    a->sA = *m[-1].len;
    switch (D_274A10) {
    case 0:
        if (D_3179D4 & 0x40) {
            fn();
            F_507F0(a);
        } else if (a->f0 < a->s8) {
            a->f0 += 1.0;
            g->f58 = a->f0;
            g->s5E = a->f0;
            F_41444();
            F_53484();
        }
        break;
    case 1:
        if (D_3179D4 & 0x40) {
            fn();
            F_507F0(a);
        } else if (a->f0 <= a->s8) {
            a->f0 += 1.0;
            g->f58 = a->f0;
            g->s5E = a->f0;
            F_41444();
            F_53484();
        } else if (D_274A14 == 0 || b->f0 >= b->s8 || b->f0 == 1.0) {
            fn();
            F_507F0(a);
        }
        break;
    case 2:
        if (D_3179D0 & 0x40) {
            a->f0 += 1.0;
            g->f58 = a->f0;
            g->s5E = a->f0;
        }
        if (a->f0 <= a->s8) {
            F_41444();
            F_53484();
        } else if (D_274A14 == 0 || b->f0 > b->s8 || b->f0 == 1.0) {
            fn();
            F_507F0(a);
        }
        break;
    case 3:
        if (D_3179D4 & 0x40) {
            fn();
            F_507F0(a);
        } else if (a->f0 <= a->s8) {
            a->f0 += D_274A18;
            g->f58 = a->f0;
            g->s5E = a->f0;
            F_41444();
            F_53484();
        } else if (D_274A14 == 0 || b->f0 > b->s8 || b->f0 == 1.0) {
            fn();
            F_507F0(a);
        }
        break;
    case 4:
        if (D_3179D4 & 0x40) {
            fn();
            F_507F0(a);
        } else if (a->f0 <= a->sA) {
            a->f0 += 1.0;
            g->f58 = a->f0;
            g->s5E = a->f0;
            F_41444();
            F_53484();
        } else if (D_274A14 == 0 || b->f0 > b->sA || b->f0 == 1.0) {
            fn();
            if (a->w4 > 1)
                a->w4--;
            F_507F0(a);
        }
        break;
    }
}
