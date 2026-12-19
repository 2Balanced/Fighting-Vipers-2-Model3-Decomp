/* FUNC 0x5FC64 0x130 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
} Obj;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0xB4];
    unsigned char bB8;             /* 0xB8 */
    unsigned char bB9;             /* 0xB9 */
} Player;

register Obj *cur asm("r12");
register Player *g asm("r14");

extern Player *D_7511C, *D_75120;
extern unsigned char D_279668, D_279669, D_27966C, D_27966D, D_279670, D_279671;
extern signed char F_60184(signed char);
extern void F_67BE4(void);
extern void F_44138(unsigned char);
extern void F_7510(int);

void F_5FC64(int sel)
{
    Player *tbl[2];
    Player *p;
    Obj *o;

    o = cur;
    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    F_7510(0xA02C0D);
    if ((sel & 1) || D_279668 != D_27966C) {
        g = D_7511C;
        p = g;
        p->bB8 = F_60184(D_279668);
        p->bB9 = D_279670;
        F_67BE4();
        p->w0 &= ~1;
        F_44138(0);
    }
    if ((sel & 2) || D_279669 != D_27966D) {
        g = D_75120;
        p = g;
        p->bB8 = F_60184(D_279669);
        p->bB9 = D_279671;
        F_67BE4();
        p->w0 &= ~1;
        F_44138(1);
    }
    g = tbl[o->b8];
}
