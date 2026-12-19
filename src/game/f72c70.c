/* FUNC 0x72C70 0xB0 */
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
    char pad[0x48];
    int w48;             /* 0x48 */
    int w4C;             /* 0x4C */
    char pad50[0x68];
    unsigned char bB8;   /* 0xB8 */
    unsigned char bB9;   /* 0xB9 */
} Obj;

extern unsigned char D_58FDB5, D_58FD9F, D_581452, D_580DA4;
extern Obj *D_7511C, *D_75120, *D_75128;
extern Rec D_483744[];
extern void F_72D20(int, int);

void F_72C70(void)
{
    Obj *a = D_7511C, *b = D_75120, *c = D_75128;
    Rec *p = &D_483744[D_58FDB5];

    a->bB8 = p->b0;
    b->bB8 = p->b1;
    a->bB9 = p->b2;
    b->bB9 = p->b3;
    D_58FD9F = p->b4;
    D_581452 = p->b5;
    c->w4C = p->s8;
    c->w48 = p->sA;
    D_580DA4 = p->b6;
    F_72D20(1, D_58FDB5 - 1);
}
