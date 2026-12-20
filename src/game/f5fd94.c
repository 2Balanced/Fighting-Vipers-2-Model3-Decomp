/* FUNC 0x5FD94 0xA4 */
/* RODATA 0xB1640 */
/* DATA 0x27968C */
extern int D_7511C, D_75120;
extern unsigned char D_58FDAA, D_58FDB0, D_581892;
extern float D_580D54;

extern void F_3F68C(int, int);
extern void F_67B94(int);
extern void F_3B59C(void);

struct Pair279688 {
    int a;    /* D_279688 */
    int b;    /* D_27968C */
};
extern struct Pair279688 D_279688;

int D_27968C = 0;

void F_5FD94(void)
{
    int zero;

    F_3F68C(0x18, 1);
    F_67B94(D_7511C);
    F_67B94(D_75120);
    D_279688.b = 0;
    D_279688.a = 0;
    zero = 0;
    D_58FDAA = zero;
    F_3B59C();
    D_581892 = 1;
    D_58FDB0 = zero;
    D_580D54 = 0.0f;
}
