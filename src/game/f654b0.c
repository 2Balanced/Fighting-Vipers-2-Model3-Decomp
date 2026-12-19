/* FUNC 0x654B0 0x790 */
/* RODATA 0xB1D80 */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    unsigned char v[4][4];
} Sides;

typedef struct {
    char pad0[0x10];
    float x, y, z;                 /* 0x10 */
    char pad1C[0xE2 - 0x1C];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0xEC - 0xE3];
    float mEC[12];                 /* 0xEC */
    float m11C[12];                /* 0x11C */
} Cam;

typedef struct {
    char pad0[0xEAC];
    int wEAC;                      /* 0xEAC */
} Player;

typedef struct {
    int v[4];
} Keys;

extern const Sides D_B1CD8;
extern float D_580D58;
extern unsigned char D_2797A8, D_58145A, D_581895;
extern int D_581738, D_5819F8;
extern Cam *D_7515C;
extern Player *D_7511C, *D_75120;
extern unsigned char D_2797B8[], D_2797B4[];
extern short D_2797AA[];
extern void F_1FC0(void), F_201C(void), F_213C(void), F_5648(void), F_56BC(void), F_67834(void);
extern void F_827C(float), F_82CC(float);
extern void F_2610(float, float, float);
extern void F_6B3C(int), F_678AC(int), F_8238(short), F_81F4(short), F_81B0(short);
extern void F_2078(float *);
extern void F_67408(int, Vec *, unsigned char *);

void F_654B0(void)
{
    F_1FC0();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    if (D_2797A8 == 0) {
        if ((D_581738 & 0x44400000) == 0x40000000) {
            F_6B3C(0x63F);
            F_6B3C(0x672);
        }
        if ((D_581738 & 0x11100000) == 0x10000000) {
            F_6B3C(0x63E);
            F_6B3C(0x671);
        }
        if (D_581738 & 0x20000000) {
            if (D_7515C->bE2 != 3) {
                F_213C();
                F_6B3C(0x62F);
            }
        }
    } else {
        if (!(D_581738 & 0x4000000)) {
            F_6B3C(0x63F);
            F_6B3C(0x672);
        }
        if (!(D_581738 & 0x1000000)) {
            F_6B3C(0x63E);
            F_6B3C(0x671);
        }
        if (D_7515C->bE2 != 3) {
            F_213C();
            F_6B3C(0x62F);
        }
    }
    F_213C();
    F_2610(0.0f, 7.0f, -360.0f);
    F_8238(D_5819F8 << 8);
    F_6B3C(0x6C2);
    F_201C();
}

static const Keys start_keys = { { 1, 8, 4, 2 } };

void F_6560C(unsigned char i)
{
    Keys key;
    unsigned short lim[4] = { 0, 0, 0, 0 };
    Player *p = D_7511C;

    key = start_keys;
    if (p->wEAC & key.v[i]) {
        D_2797B8[i] = 1;
        lim[i] = 0x2000;
    }
    p = D_75120;
    if (p->wEAC & key.v[i]) {
        D_2797B8[i] = 1;
        lim[i] = 0x2000;
    }
    if (D_2797B8[i] != 0) {
        F_81B0(D_2797AA[i]);
        if (D_2797B4[i] == 0)
            D_2797AA[i] += 0x400;
        else
            D_2797AA[i] -= 0x400;
        if (D_2797AA[i] > lim[i])
            D_2797B4[i] = 1;
        if (D_2797AA[i] < -lim[i]) {
            D_2797B4[i] = 0;
            D_2797B8[i]++;
        }
    }
    lim[i] -= D_2797B8[i] * 0x400;
    if (lim[i] == 0)
        D_2797B8[i] = 0;
}

void F_657F0(void)
{
    F_1FC0();
    F_827C(D_580D58);
    F_82CC(D_580D58);
    if ((D_2797A8 | (D_581738 & 0x80000000)) == 0) {
        F_5648();
        F_678AC(2);
        F_67834();
        F_6B3C(0x5D4);
        F_56BC();
    } else
        F_6B3C(0x5D4);
    F_81F4(0x4000);
    if ((D_2797A8 | (D_581738 & 0x40000000)) == 0) {
        F_5648();
        F_678AC(2);
        F_67834();
        F_6B3C(0x5D4);
        F_56BC();
    } else
        F_6B3C(0x5D4);
    F_81F4(0x4000);
    if ((D_2797A8 | (D_581738 & 0x20000000)) == 0) {
        F_5648();
        F_678AC(2);
        F_67834();
        F_6B3C(0x5D4);
        F_56BC();
    } else
        F_6B3C(0x5D4);
    F_81F4(0x4000);
    if ((D_2797A8 | (D_581738 & 0x10000000)) == 0) {
        F_5648();
        F_678AC(2);
        F_67834();
        F_6B3C(0x5D4);
        F_56BC();
    } else
        F_6B3C(0x5D4);
    F_201C();
}

/* Draws the sides of the cage that face the camera and are in view. */
void F_65968(void)
{
    Vec p[8];
    float v[24] = {
        -1.0f, 0.0f, -1.0f, -1.0f, 0.0f, 1.0f, 1.0f, 0.0f, 1.0f, 1.0f, 0.0f, -1.0f,
        -1.0f, 1.0f, -1.0f, -1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f, -1.0f
    };
    float n[8] = { 0.0f, -1.0f, -1.0f, 0.0f, 0.0f, 1.0f, 1.0f, 0.0f };
    Sides s = D_B1CD8;
    unsigned char out[8];
    short no[4] = { 0x5D0, 0x5D3, 0x5D2, 0x5D1 };
    Cam *c = D_7515C;
    float x = c->x;
    float z = c->z;
    float dx, dz;
    int i;

    F_1FC0();
    if (D_58145A == 3 && c->bE2 == 3 && D_581895 != 0)
        F_2078(c->m11C);
    else
        F_2078(c->mEC);
    for (i = 0; i < 8; i++) {
        p[i].x = v[i * 3] * 12.0;
        p[i].y = v[i * 3 + 1] * 5.0;
        p[i].z = v[i * 3 + 2] * 12.0;
    }
    F_67408(8, p, out);
    F_201C();
    for (i = 0; i < 4; i++) {
        dx = n[i * 2] * 12.0 - x;
        dz = n[i * 2 + 1] * 12.0 - z;
        if (dx * n[i * 2] * 12.0 + dz * n[i * 2 + 1] * 12.0 > 0.0) {
            if (!(out[s.v[i][0]] & out[s.v[i][1]] & out[s.v[i][2]] & out[s.v[i][3]]))
                F_6B3C(no[i]);
        }
    }
}
