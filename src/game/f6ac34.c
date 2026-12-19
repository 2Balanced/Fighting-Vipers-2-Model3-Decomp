/* FUNC 0x6AC34 0x424 */
/* RODATA 0xB2508 */
typedef struct {
    char pad0[0xA];
    short sA, sC;                  /* 0xA */
    char padE[2];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0xE2 - 0x1C];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0x29A - 0xE3];
    short s29A;                    /* 0x29A */
} Obj;

extern Obj *D_7515C;
extern short D_580B78, D_580B7A;
extern float D_580B74;
extern unsigned short D_26941C[], D_269480[], D_2694F4[], D_269518[], D_26953C[], D_269560[], D_269584[];
extern unsigned char D_580B40;
extern unsigned int D_580B64, D_580B68, D_580B6C;
extern int D_58FD54;
extern void F_3BA30(int, int, int, int);
extern void F_3BC18();
extern void F_3C164(short, short, short, short);

static inline void put2(unsigned char n, short x, short y)
{
    F_3C164(n / 10, x, y, 0);
    F_3C164(n % 10, x + 3, y, 0);
}

static inline void put2z(unsigned char n, short x, short y)
{
    if (n / 10)
        F_3C164(n / 10, x, y, 0);
    F_3C164(n % 10, x + 3, y, 0);
}

void F_6AC34(void)
{
    unsigned char n = D_580B40 + 1;

    F_3BC18(D_269480, 0x21, 0x12, 0xB, 0);
    switch (n) {
    case 1:
        F_3BC18(D_26953C, 0x21, 0x1E, 0xF, 0);
        F_3C164(1, 0x1A, 0xF, 0);
        break;
    case 2:
        F_3BC18(D_2694F4, 0x21, 0x1E, 0xF, 0);
        F_3C164(2, 0x1A, 0xF, 0);
        break;
    case 3:
        F_3BC18(D_269518, 0x21, 0x1E, 0xF, 0);
        F_3C164(3, 0x1A, 0xF, 0);
        break;
    case 10:
        F_3BC18(D_269560, 0x21, 0x1E, 0xF, 0);
        F_3C164(1, 0x17, 0xF, 0);
        F_3C164(0, 0x1A, 0xF, 0);
        break;
    default:
        F_3BC18(D_269560, 0x21, 0x1E, 0xF, 0);
        F_3C164(n, 0x1A, 0xF, 0);
        break;
    }
    if (D_580B64 & 8) {
        if (D_580B6C / 10 != 0)
            F_3C164(D_580B6C / 10, 0x16, 0x23, 0);
        F_3C164(D_580B6C % 10, 0x19, 0x23, 0);
        F_3BC18(D_269584, 0x21, 0x1D, 0x23, 0);
    } else {
        F_3BC18(D_26941C, 0x21, 0x13, 0x22, 0);
        put2z(D_580B68 / 3840, 0x15, 0x25);
        F_3BA30(0x43, 0x1B, 0x25, 0);
        put2(D_580B68 / 64 % 60, 0x1C, 0x25);
        F_3BA30(0x44, 0x22, 0x25, 0);
        put2((D_580B68 & 0x3F) * 100 / 64, 0x23, 0x25);
    }
    put2((D_58FD54 - 0x80) / 64, 4, 4);
}

void F_6AFE4(void)
{
    D_580B78 = 0;
    D_580B7A = 0x80;
    D_580B74 = 15.0f;
    D_7515C->sA = 0;
    D_7515C->sC = 0;
    D_7515C->s29A = 0x2000;
    D_7515C->f10 = 0;
    D_7515C->f14 = 2.0f;
    D_7515C->f18 = 15.0f;
    D_7515C->bE2 = 0x23;
}
