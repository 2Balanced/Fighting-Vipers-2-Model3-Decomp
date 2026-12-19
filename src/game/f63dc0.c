/* FUNC 0x63DC0 0x150 */
typedef struct Item Item;

typedef struct {
    Item **table;                  /* 0x0 */
    short s4;                      /* 0x4 */
    short n;                       /* 0x6 */
} Ent;

typedef struct {
    char pad0[0x60];
    int w60;                       /* 0x60 */
    char pad64[0x80 - 0x64];
    short s80;                     /* 0x80 */
    char pad82[0x86 - 0x82];
    short s86;                     /* 0x86 */
    char pad88[0x90 - 0x88];
    unsigned char b90;             /* 0x90 */
    char pad91[0x94 - 0x91];
    unsigned char b94;             /* 0x94 */
} Cur;

typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x4C - 4];
    union { int w; unsigned char b; } u4C;   /* 0x4C */
    char pad50[0x5E - 0x50];
    short s5E;                     /* 0x5E */
    char pad60[0x74 - 0x60];
    int w74;                       /* 0x74 */
    char pad78[0xB8 - 0x78];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0x1A2E - 0xB9];
    short s1A2E;                   /* 0x1A2E */
    short s1A30;                   /* 0x1A30 */
} G;

register Cur *cur asm("r12");
register G *g asm("r14");
register G *g2 asm("r15");

extern Ent D_849F8[], D_84A78[], D_84AF8[], D_84B78[];
extern void F_64548(void), F_62FB8(void);
extern unsigned char F_6475C(void);
extern int F_64474(Item **, int);

void F_63DC0(void)
{
    signed char a = g->bB8;
    signed char b = cur->b94 << 2;
    int i = a;
    Item **table;
    int n;

    if (cur->b90 == 1) {
        int n = g->u4C.w;

        if (cur->w60 & 4)
            return;
        if ((n & 0x3F000000) && g->s5E < g->s1A30)
            return;
        F_64548();
        F_62FB8();
        return;
    }
    if (g2->u4C.b == 0x2B && g2->s5E < g2->s1A2E - 5)
        return;
    if (g2->w74 < 0) {
        if (g2->w0 & 0x800000) {
            table = D_84B78[a].table;
            n = D_84B78[a].n;
        } else {
            table = D_84AF8[a].table;
            n = D_84AF8[a].n;
        }
    } else if (F_6475C() < b) {
        if (g2->w0 & 0x800000) {
            table = D_84A78[a].table;
            n = D_84A78[a].n;
        } else {
            table = D_849F8[a].table;
            n = D_849F8[a].n;
        }
    } else {
        table = D_849F8[i].table;
        n = D_849F8[i].n;
    }
    F_64474(table, n);
    cur->b90++;
    cur->s80 = cur->s86;
}
