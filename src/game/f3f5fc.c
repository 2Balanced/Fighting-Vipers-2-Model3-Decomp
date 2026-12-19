/* FUNC 0x3F5FC 0x90 */
typedef struct {
    unsigned char a;      /* 0x0 */
    unsigned char b;      /* 0x1 */
    unsigned char c[10];  /* 0x2 */
    unsigned char d[10];  /* 0xC */
} Rec;

typedef struct {
    char pad0[4];
    int a;                /* 0x4 */
    char pad1[0xC];
    int b;                /* 0x14 */
} Rec2;

extern Rec D_5809EC, D_580A02;
extern Rec2 D_3179CC;

void F_3F5FC(void)
{
    Rec2 *p;
    int i;

    for (i = 0; i < 10; i++) {
        D_5809EC.c[i] = 0;
        D_5809EC.d[i] = 0;
    }
    for (i = 0; i < 10; i++) {
        D_580A02.c[i] = 0;
        D_580A02.d[i] = 0;
    }
    D_5809EC.a = 0x18;
    D_580A02.a = 0x18;
    D_5809EC.b = 8;
    D_580A02.b = 8;
    p = &D_3179CC;
    p->a = 0;
    p->b = 0;
}
