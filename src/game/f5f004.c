/* FUNC 0x5F004 0x33C */
/* RODATA 0xB1634 */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[4];
    signed char b8;                /* 0x8 */
} Obj;

typedef struct {
    char pad0[0xA8];
    float fA8;                     /* 0xA8 */
    char padAC[0xB8 - 0xAC];
    unsigned char bB8, bB9;        /* 0xB8 */
} Player;

typedef struct {
    char pad0[0x5C];
    float f5C;                     /* 0x5C */
} Chara;

typedef struct {
    char pad0[0xA];
    short sA, sC, sE;              /* 0xA */
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0xE2 - 0x1C];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0x29A - 0xE3];
    short s29A;                    /* 0x29A */
} Cam;

typedef struct {
    unsigned int held;
    char pad4[0xC];
} Pad;                             /* 0x10 */

register Obj *cur asm("r12");
register Player *g asm("r14");

extern Player *D_7511C, *D_75120;
extern Obj *D_75108, *D_7510C;
extern Cam *D_7515C;
extern Chara *D_7F9CC[];
extern const float D_B1610[2];
extern Pad D_3179CC[];
extern unsigned char D_58FD9F, D_5818F6[], D_279668[], D_279670[], D_580E08, D_2748BC[], D_2748B8[], D_58FDAA, D_58145F, D_279691, D_279692;
extern int D_279694[], D_2750B8;
extern float D_279680[];
extern unsigned short D_26FD68[];

extern void pmg_set_defaults(void), F_3F68C(int, int), load_stage_record(void), F_3B5E4(void), F_70EA8(void), F_5B05C(void), F_60584(void), F_67BE4(void);
extern signed char F_60184(signed char);
extern void F_44138(unsigned char);
extern void F_3BC18();

void F_5F004(void)
{
    Player *tbl[2];
    Player *p;
    Cam *c;
    Obj *o;

    tbl[0] = D_7511C;
    tbl[1] = D_75120;
    pmg_set_defaults();
    F_3F68C(0x14, 0xA);
    D_58FD9F = 0x1A;
    load_stage_record();
    F_3B5E4();
    F_70EA8();
    F_5B05C();
    if (D_3179CC[0].held & 0x200)
        D_5818F6[0] = 1;
    if (D_3179CC[1].held & 0x200)
        D_5818F6[1] = 1;
    if (D_3179CC[0].held & 0x100)
        D_5818F6[0] = 0;
    if (D_3179CC[1].held & 0x100)
        D_5818F6[1] = 0;
    c = D_7515C;
    c->f10 = 0;
    c->f14 = 0.6f;
    c->f18 = 3.1f;
    c->sA = 0;
    c->sC = 0;
    c->sE = 0;
    c->s29A = 0x2000;
    c->bE2 = 0;
    o = cur;
    D_279694[0] = 0;
    D_279694[1] = 0;
    if (D_279668[0] == D_279668[1])
        F_60584();
    if (D_580E08 != 0) {
        D_2748BC[0] = D_2748BC[1] = 0xFF;
        D_2748B8[0] = D_2748B8[1] = 0xFF;
        D_580E08 = 0;
    }
    if (D_2750B8 != 0) {
        D_2748BC[0] = D_2748BC[1] = 0xFF;
        D_2748B8[0] = D_2748B8[1] = 0xFF;
    }
    if ((D_58FDAA & 1) || (D_75108->w0 & 2)) {
        g = D_7511C;
        p = g;
        p->bB8 = F_60184(D_279668[0]);
        p->bB9 = D_279670[0];
        p->fA8 = D_7F9CC[p->bB8]->f5C;
        F_67BE4();
        F_44138(0);
        D_279680[0] = D_B1610[0];
    }
    if ((D_58FDAA & 2) || (D_7510C->w0 & 2)) {
        g = D_75120;
        p = g;
        p->bB8 = F_60184(D_279668[1]);
        p->bB9 = D_279670[1];
        p->fA8 = D_7F9CC[p->bB8]->f5C;
        F_67BE4();
        F_44138(1);
        D_279680[1] = D_B1610[1];
    }
    g = tbl[o->b8];
    o->w0 &= ~0x20;
    if (D_58145F != 0)
        F_3BC18(D_26FD68, 0x26, 0x15, 8, 0);
    D_279691 = 0;
    D_279692 = 0;
}
