/* FUNC 0x6252C 0x190 */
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
extern const unsigned char D_B18C2[][32];
extern Ent D_82F88[];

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
