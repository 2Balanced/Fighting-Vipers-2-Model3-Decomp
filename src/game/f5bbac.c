/* FUNC 0x5BBAC 0x90 */
typedef struct {
    unsigned short a;
    unsigned short b;
} Pair;

extern unsigned char D_279638[];
extern void F_3BDB8(int, int, int, int);

void F_5BBAC(unsigned char idx)
{
    Pair tbl[2] = {{5, 9}, {53, 9}};

    F_3BDB8(0x5f, tbl[idx].a, tbl[idx].b, 0);
    D_279638[idx] = 0;
}
