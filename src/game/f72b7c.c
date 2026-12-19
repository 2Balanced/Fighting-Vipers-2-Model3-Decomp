/* FUNC 0x72B7C 0xF4 */
typedef struct {
    unsigned char b0;    /* 0x0 */
    unsigned char b1;    /* 0x1 */
    unsigned char b2;    /* 0x2 */
    unsigned char b3;    /* 0x3 */
    unsigned char b4;    /* 0x4 */
    unsigned char b5;    /* 0x5 */
    unsigned char b6;    /* 0x6 */
    char pad7[1];        /* 0x7 */
    short s8;            /* 0x8 */
    short sA;            /* 0xA */
} Rec;

typedef struct {
    char pad[0x46];
    unsigned short s46;      /* 0x46 */
    char pad1[2];            /* 0x48 */
    unsigned short s4A;      /* 0x4A */
    char pad2[2];            /* 0x4C */
    unsigned short s4E;      /* 0x4E */
    char pad3[0xE];          /* 0x50 */
    unsigned short s5E;      /* 0x5E */
    char pad4[0x58];         /* 0x60 */
    unsigned char bB8;       /* 0xB8 */
    unsigned char bB9;       /* 0xB9 */
} Obj;

extern unsigned char D_5814AB, D_58145F, D_58145C, D_581457;
extern unsigned char D_58FD9F, D_581452;
extern Obj *D_7511C, *D_75120, *D_75128;
extern Rec D_483744[];
extern void F_72D20(int, int);

void F_72B7C(void)
{
    Obj *a, *b, *c;
    Rec *p;

    if (D_5814AB == 0)
        return;
    if (D_58145F != 0)
        return;
    a = D_7511C;
    b = D_75120;
    c = D_75128;
    p = &D_483744[D_58145C];
    p->b0 = a->bB8;
    p->b1 = b->bB8;
    p->b2 = a->bB9;
    p->b3 = b->bB9;
    p->b4 = D_58FD9F;
    p->b5 = D_581452;
    p->b6 = D_581457;
    if (D_581452 != 3) {
        p->sA = c->s4A;
        p->s8 = c->s4E;
    } else {
        p->s8 = c->s5E;
        p->sA = c->s46;
    }
    F_72D20(0, D_58145C - 1);
}
