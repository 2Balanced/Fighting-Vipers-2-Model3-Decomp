/* FUNC 0x73330 0x2E4 */
/* RODATA 0xB4280 */
typedef struct {
    char pad0[0x58];
    float f58;                     /* 0x58 */
    char pad5C[2];
    short s5E;                     /* 0x5E */
} Player;

typedef struct {
    unsigned short h0;             /* 0x0 */
    short s2, s4, s6;              /* 0x2 */
    unsigned short h8;             /* 0x8 */
    unsigned short hA;             /* 0xA */
} Rec;

typedef struct {
    char pad0[0x14];
    unsigned short *p14;           /* 0x14 */
    Rec *p18;                      /* 0x18 */
    char pad1C[0x20 - 0x1C];
    unsigned short h20;            /* 0x20 */
} Scene;

typedef struct {
    int w0;                        /* 0x0 */
} Flags;

register Player *cur asm("r12");
register Player *g asm("r14");
register Player *g2 asm("r15");

extern short D_580DD2;
extern Player *D_580DF8, *D_580DE8;
extern unsigned char D_580DCC, D_292914, D_580F00, D_58FD9F;
extern int D_580DEC, D_580DB0, D_580E10, D_580E0C, D_580DC0, D_580DC4, D_580E1C;
extern int D_580DE4, D_580E18, D_580EA0;
extern Flags *D_75130, *D_75140, *D_75144;
extern void F_41444(void), F_53484(void), F_3B498(void), load_stage_record(void);
extern void F_5E790(unsigned char, short, short);
extern void F_743B0(int);

void F_73330(Scene *s)
{
    unsigned short *t = s->p14;
    int hit;
    Rec *r;

    g = cur = D_580DF8;
    g2 = D_580DE8;
    g->f58 = g->s5E = D_580DD2;
    F_41444();
    F_53484();
    hit = 0;
    if (D_580DD2 >= t[D_580DCC]) {
        D_580DCC++;
        hit = 1;
    }
    r = &s->p18[D_580DEC];
    if (D_292914 == 0)
        F_3B498();
    if (D_580DB0 != 0) {
        if (D_580E10 == r->h8) {
            D_580E0C = 0xF;
            D_580DC0 = r->s2;
            D_580E1C = r->s4;
            D_580DE4 = r->hA;
            D_580E18 = r->h0;
            D_580DC4 = r->s6;
            D_580DEC++;
        }
        if (D_580DE4 > 0) {
            D_580DE4--;
            F_5E790(D_580E18, D_580DC0, D_580E1C);
        }
        if (D_580E0C > 0) {
            D_580E0C--;
            F_743B0(D_580DC4);
        }
    }
    D_580E10++;
    if (D_580DD2 == 1 || hit) {
        D_75130->w0 |= 0xC;
        D_75140->w0 |= 4;
        D_75144->w0 |= 4;
        if (s->h20 == 6 && D_580DCC == 2) {
            D_58FD9F = 0x16;
            load_stage_record();
        }
    }
    if (D_580F00 & 0x80) {
        if (D_580EA0 & 1)
            D_580DD2 += 4;
        else if (D_580EA0 & 2)
            D_580DD2 -= 4;
        else
            D_580DD2++;
        if (D_580DD2 < 0)
            D_580DD2 = 0;
    } else
        D_580DD2++;
}
