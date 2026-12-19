/* FUNC 0x5CDC4 0x15C */
typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
} Obj;

extern unsigned char D_58145A, D_58145C;
extern Obj *D_7511C, *D_75120;
extern int D_11F760[][2];
extern int D_5819F8;
extern void F_3B498(void);
extern void F_3BA30(int, short, short, short);
extern void F_3BDB8(int, short, short, short);

void F_5CDC4(void)
{
    unsigned char n = D_58145C - 1;
    unsigned char a = n / 10;
    unsigned char b = n % 10;
    Obj *p = D_7511C;

    F_3B498();
    F_3BA30(0x101, 0xD, 4, 0);
    F_3BA30(0x102, 0x12, 0x19, 0);
    F_3BA30(0xF6, 3, 0x25, 0);
    if (a != 0)
        F_3BA30(a + 0xF7, 0x1A, 0x1E, 0);
    F_3BA30(b + 0xF7, 0x1F, 0x1E, 0);
    if (D_58145A == 2)
        p = D_75120;
    if (D_11F760[p->bB8][0] < n) {
        if ((D_5819F8 & 0x1F) <= 0x18)
            F_3BA30(0xF5, 0xD, 0x2A, 0);
        else
            F_3BDB8(0xF5, 0xD, 0x2A, 0);
    }
}
