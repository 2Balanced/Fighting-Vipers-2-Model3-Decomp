/* FUNC 0x66BBC 0x1F0 */
/* RODATA 0xB1EE8 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad0[0xE2];
    unsigned char e2;              /* 0xE2 */
    char padE3[0xEC - 0xE3];
    float mEC[12];                 /* 0xEC */
    float m11C[12];                /* 0x11C */
} P;

typedef struct {
    char pad[2];
    unsigned short v;
} Ctl;

extern P *D_7515C;
extern unsigned char D_58145A, D_581895;
extern float D_5819BC[];
extern Ctl D_5819F8;
extern void F_1FC0(void), F_201C(void);
extern void F_2078(float *), F_20D4(float *);
extern void F_2610(float, float, float);
extern void F_67408(int, Vec *, unsigned char *);
extern void F_81B0(int), F_81F4(int), F_8238(int);
extern void F_6B3C(int);

void F_66BBC(float x, float y, float z, short a, short b)
{
    Vec v[8] = {
        { -19.0f, -2.9f, -14.6f }, { 14.9f, -2.9f, -14.6f }, { 14.9f, -2.9f, 14.6f }, { -19.0f, -2.9f, 14.6f },
        { -19.0f, 4.1f, -14.6f }, { 14.9f, 4.1f, -14.6f }, { 14.9f, 4.1f, 14.6f }, { -19.0f, 4.1f, 14.6f }
    };
    unsigned char out[8];
    P *p = D_7515C;
    unsigned char all;
    int i;

    F_1FC0();
    if (D_58145A == 3 && p->e2 == 3 && D_581895 != 0)
        F_2078(p->m11C);
    else
        F_2078(p->mEC);
    all = 0xFF;
    F_2610(x, y, z);
    F_67408(8, v, out);
    F_201C();
    for (i = 0; i < 8; i++)
        all &= out[i];
    F_1FC0();
    F_2610(x, y, z);
    F_81B0(a);
    F_81F4(b);
    F_8238(a);
    F_20D4(D_5819BC);
    if (all == 0) {
        F_6B3C(0x716);
        F_2078(D_5819BC);
        F_2610(0.3f, 4.0f, 0);
        F_81F4(D_5819F8.v << 13);
        F_6B3C(0x72F);
        F_2078(D_5819BC);
        F_2610(-16.8f, 1.85f, -0.8f);
        F_8238(D_5819F8.v << 13);
        F_6B3C(0x72B);
    }
    F_2078(D_5819BC);
    F_2610(5.0f, -3.3f, 0);
    F_6B3C(0x721);
    F_201C();
}
