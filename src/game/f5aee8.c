/* FUNC 0x5AEE8 0xA8 */
typedef struct {
    char pad[0x66];
    short a;      /* 0x66 */
    short b;      /* 0x68 */
} Rec;

extern unsigned char D_581452, D_581453;
extern Rec *D_7511C, *D_75120;
extern char D_2371CC[], D_237658[], D_2374D4[], D_237350[];
extern void F_3BC18(char *, int, int, int, int);

void F_5AEE8(void)
{
    Rec *r;

    if (D_581453 == 2)
        F_3BC18(D_2371CC, 8, 0xc, 0x15, 0);
    else if (D_581452 == 2)
        F_3BC18(D_237658, 8, 0xc, 0x15, 0);
    else {
        if (D_581453 == 0)
            r = D_7511C;
        else
            r = D_75120;
        if (r->a == r->b)
            F_3BC18(D_2374D4, 8, 0xc, 0x15, 0);
        else
            F_3BC18(D_237350, 8, 0xc, 0x15, 0);
    }
}
