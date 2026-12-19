/* FUNC 0x6FC94 0x130 */
typedef struct {
    char pad0[0xB8];
    unsigned char bB8;             /* 0xB8 */
} Player;

typedef struct {
    char pad0[0x264];
    int w264, w268, w26C, w270;    /* 0x264 */
    int w274, w278;                /* 0x274 */
    char pad27C[0x2C0 - 0x27C];
    int w2C0[16];                  /* 0x2C0 */
    int w300[16];                  /* 0x300 */
} Book;

extern Player *D_7511C, *D_75120;
extern Book D_11F024;
extern unsigned char D_58145A, D_58145B, D_58FDB1[2];

void F_6FC94(void)
{
    Player *a = D_7511C, *b = D_75120;

    switch (D_58145A) {
    case 1:
        D_11F024.w2C0[a->bB8]++;
        D_11F024.w274++;
        D_58FDB1[0] = 1;
        break;
    case 2:
        D_11F024.w2C0[b->bB8]++;
        D_11F024.w274++;
        D_58FDB1[1] = 1;
        break;
    case 3:
        if (D_58145B != 1)
            D_11F024.w300[a->bB8]++;
        if (D_58145B != 2)
            D_11F024.w300[b->bB8]++;
        D_58FDB1[0] = 1;
        D_58FDB1[1] = 1;
        D_11F024.w278++;
        break;
    case 0:
    default:
        break;
    }
}
