/* FUNC 0x3F6F4 0x80 */
typedef struct {
    int a;                    /* 0x0 */
    int b;                    /* 0x4 */
    int c;                    /* 0x8 */
    char pad[0x10 - 0xC];
    int d;                    /* 0x10 */
    int e;                    /* 0x14 */
    int f;                    /* 0x18 */
} Rec;

extern Rec D_3179CC;
extern char D_5809EC[], D_580A02[];
extern void F_3F774(char *, int *, int, int);

void F_3F6F4(void)
{
    D_3179CC.b = 0;
    D_3179CC.e = 0;
    F_3F774(D_5809EC, &D_3179CC.b, D_3179CC.c, D_3179CC.a);
    F_3F774(D_580A02, &D_3179CC.e, D_3179CC.f, D_3179CC.d);
}
