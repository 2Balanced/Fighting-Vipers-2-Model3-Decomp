/* FUNC 0x6221C 0x174 */
typedef struct {
    unsigned short h0, h2, h4, h6;
    unsigned char b8[8];
} Ent;                             /* 0x10 */

typedef struct {
    char pad0[0x54];
    int w54, w58, w5C;             /* 0x54 */
    char pad60[8];
    short s68;                     /* 0x68 */
    char pad6A[8];
    short s72, s74, s76, s78, s7A, s7C, s7E, s80, s82;  /* 0x72 */
    unsigned short h84, h86, h88;  /* 0x84 */
    short s8A, s8C, s8E;           /* 0x8A */
    unsigned char b90, b91, b92, b93;  /* 0x90 */
    unsigned char b94, b95, b96, b97;  /* 0x94 */
    unsigned char b98[8];          /* 0x98 */
    unsigned char bA0, bA1, bA2, bA3, bA4, bA5, bA6, bA7;  /* 0xA0 */
} Obj;

register Obj *cur asm("r12");

extern int D_58FD4C, D_581428;
extern unsigned char D_58145C;
extern const signed char D_B1890[][10];
extern Ent D_82F88[];
extern void F_62FB8(void), F_64548(void);

void F_6221C(void)
{
    int n;

    n = D_B1890[D_581428][D_58145C - 1];
    if (D_58FD4C & 0x30000000)
        n = 0x1F;
    cur->w54 = 0;
    cur->w58 = 0;
    cur->w5C = 0;
    cur->s76 = 0;
    cur->s78 = 0;
    cur->s7A = 0;
    cur->s7C = 0;
    cur->s68 = 0;
    cur->b90 = 0;
    cur->b91 = 0;
    cur->b92 = 0;
    cur->b93 = 0;
    cur->s72 = 0;
    cur->s7E = 0;
    cur->s80 = 0;
    cur->s82 = 0;
    cur->s74 = 0;
    cur->b96 = 0;
    cur->b97 = 0;
    cur->b95 = 0;
    cur->b94 = n;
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
    cur->bA0 = 0;
    cur->bA1 = 0;
    cur->bA2 = 0;
    cur->bA3 = 0;
    cur->bA4 = 0;
    cur->bA5 = 0;
    cur->bA6 = 0;
    cur->bA7 = 0;
    cur->s8A = 0;
    cur->s8C = 0;
    cur->s8E = 0;
    cur->s7E = 8;
    cur->s80 = 8;
    F_62FB8();
    F_64548();
}
