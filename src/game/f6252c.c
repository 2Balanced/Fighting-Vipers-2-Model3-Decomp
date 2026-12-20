/* FUNC 0x6252C 0x190 */
/* RODATA 0xB18C2 */
typedef struct {
    unsigned short h0, h2, h4, h6;
    unsigned char b8[8];
} Ent;                             /* 0x10 */

typedef struct {
    char pad0[0x84];
    unsigned short h84, h86, h88;  /* 0x84 */
    char pad8A[0x94 - 0x8A];
    signed char b94;               /* 0x94 */
    unsigned char b95;             /* 0x95 */
    char pad96[2];
    unsigned char b98[8];          /* 0x98 */
} Obj;

register Obj *cur asm("r12");

extern int D_58FD4C, D_58FD50, D_581428;
extern unsigned int D_581414;
extern unsigned char D_58145A, D_58145C, D_58145F;
extern const unsigned char D_B1890[][10];
extern Ent D_82F88[];

const unsigned char D_B18C2[][32] = {
    {0, 1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 6, 7, 8, 9, 10, 12, 14, 15, 16, 17, 19, 21, 23, 24, 25, 26, 27, 28, 29, 30, 30},
    {1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 27, 29, 30, 30, 30, 30, 30, 30},
    {2, 3, 5, 6, 8, 9, 11, 12, 14, 15, 17, 18, 20, 21, 23, 24, 26, 27, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30},
    {3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 28, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30},
    {4, 6, 9, 11, 14, 16, 19, 21, 23, 26, 29, 29, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30,
        30, 30, 30, 30, 30},
};

void F_6252C(void)
{
    unsigned char n;
    unsigned int k;

    if (!(D_58FD4C & 0x1000000))
        return;
    if (!(D_58FD50 & 0x180000))
        return;
    if (!(D_58145A == 1 || D_58145A == 2))
        return;
    if (D_58145F == 0 && D_58145C > 2) {
        n = D_581414 / 960;
        n += D_B1890[D_581428][D_58145C - 1];
    } else {
        k = D_58145C - 1;
        if (k > 31)
            k = 31;
        n = D_B18C2[D_581428][k];
    }
    if (n > 30)
        n = 30;
    if (n != cur->b94)
        cur->b94 = n;
    if (cur->b95 != 0) {
        cur->b94 = cur->b95;
        n = cur->b95;
    }
    cur->h84 = D_82F88[n].h0;
    cur->h86 = D_82F88[n].h2;
    cur->h88 = D_82F88[n].h4;
    cur->b98[0] = D_82F88[n].b8[0];
    cur->b98[1] = D_82F88[n].b8[1];
    cur->b98[2] = D_82F88[n].b8[2];
    cur->b98[3] = D_82F88[n].b8[3];
    cur->b98[4] = D_82F88[n].b8[4];
    cur->b98[5] = D_82F88[n].b8[5];
    cur->b98[6] = D_82F88[n].b8[6];
    cur->b98[7] = D_82F88[n].b8[7];
}
