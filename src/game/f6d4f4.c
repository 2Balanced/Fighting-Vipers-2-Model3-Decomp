/* FUNC 0x6D4F4 0x64 */
typedef struct {
    char pad0[0x20];
    short a;                    /* 0x20 */
    short b;                    /* 0x22 */
    char pad1[0x2C - 0x24];
    unsigned char c;            /* 0x2C */
    unsigned char d;            /* 0x2D */
    unsigned char e;            /* 0x2E */
    unsigned char f;            /* 0x2F */
    unsigned char g;            /* 0x30 */
    unsigned char h;            /* 0x31 */
    unsigned char i;            /* 0x32 */
    char pad2[0x34 - 0x33];
    unsigned char j;            /* 0x34 */
    unsigned char k;            /* 0x35 */
    unsigned char l;            /* 0x36 */
    char pad3[0x38 - 0x37];
    unsigned char m;            /* 0x38 */
    unsigned char n;            /* 0x39 */
    unsigned char o;            /* 0x3A */
} T;

extern T D_120520;

void F_6D4F4(void)
{
    int two = 2;
    int one = 1;

    D_120520.c = two;
    D_120520.d = 3;
    D_120520.k = 0x1e;
    D_120520.l = 0x2d;
    D_120520.e = two;
    D_120520.a = 0xd2;
    D_120520.b = 0xd2;
    D_120520.f = one;
    D_120520.g = 0;
    D_120520.h = one;
    D_120520.i = 0;
    D_120520.m = 0;
    D_120520.j = one;
    D_120520.n = 0;
    D_120520.o = one;
}
