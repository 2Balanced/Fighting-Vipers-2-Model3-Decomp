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
extern void mtx_push(void), mtx_pop(void), mtx_identity(void), pmg_push_state(void), pmg_pop_state(void), F_67834(void);
extern void mtx_scale_x(float), mtx_scale_z(float);
extern void mtx_translate(float, float, float);
extern void pmg_draw_model(int), F_678AC(int), mtx_turn_z(short), mtx_turn_y(short), mtx_turn_x(short);
extern void mtx_load(float *);
extern void F_67408(int, Vec *, unsigned char *);

void F_654B0(void)
{
    mtx_push();
    mtx_scale_x(D_580D58);
    mtx_scale_z(D_580D58);
    if (D_2797A8 == 0) {
        if ((D_581738 & 0x44400000) == 0x40000000) {
            pmg_draw_model(0x63F);
            pmg_draw_model(0x672);
        }
        if ((D_581738 & 0x11100000) == 0x10000000) {
            pmg_draw_model(0x63E);
            pmg_draw_model(0x671);
        }
        if (D_581738 & 0x20000000) {
            if (D_7515C->bE2 != 3) {
                mtx_identity();
                pmg_draw_model(0x62F);
            }
        }
    } else {
        if (!(D_581738 & 0x4000000)) {
            pmg_draw_model(0x63F);
            pmg_draw_model(0x672);
        }
        if (!(D_581738 & 0x1000000)) {
            pmg_draw_model(0x63E);
            pmg_draw_model(0x671);
        }
        if (D_7515C->bE2 != 3) {
            mtx_identity();
            pmg_draw_model(0x62F);
        }
    }
    mtx_identity();
    mtx_translate(0.0f, 7.0f, -360.0f);
    mtx_turn_z(D_5819F8 << 8);
    pmg_draw_model(0x6C2);
    mtx_pop();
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
        mtx_turn_x(D_2797AA[i]);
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
    mtx_push();
    mtx_scale_x(D_580D58);
    mtx_scale_z(D_580D58);
    if ((D_2797A8 | (D_581738 & 0x80000000)) == 0) {
        pmg_push_state();
        F_678AC(2);
        F_67834();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_turn_y(0x4000);
    if ((D_2797A8 | (D_581738 & 0x40000000)) == 0) {
        pmg_push_state();
        F_678AC(2);
        F_67834();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_turn_y(0x4000);
    if ((D_2797A8 | (D_581738 & 0x20000000)) == 0) {
        pmg_push_state();
        F_678AC(2);
        F_67834();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_turn_y(0x4000);
    if ((D_2797A8 | (D_581738 & 0x10000000)) == 0) {
        pmg_push_state();
        F_678AC(2);
        F_67834();
        pmg_draw_model(0x5D4);
        pmg_pop_state();
    } else
        pmg_draw_model(0x5D4);
    mtx_pop();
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

    mtx_push();
    if (D_58145A == 3 && c->bE2 == 3 && D_581895 != 0)
        mtx_load(c->m11C);
    else
        mtx_load(c->mEC);
    for (i = 0; i < 8; i++) {
        p[i].x = v[i * 3] * 12.0;
        p[i].y = v[i * 3 + 1] * 5.0;
        p[i].z = v[i * 3 + 2] * 12.0;
    }
    F_67408(8, p, out);
    mtx_pop();
    for (i = 0; i < 4; i++) {
        dx = n[i * 2] * 12.0 - x;
        dz = n[i * 2 + 1] * 12.0 - z;
        if (dx * n[i * 2] * 12.0 + dz * n[i * 2 + 1] * 12.0 > 0.0) {
            if (!(out[s.v[i][0]] & out[s.v[i][1]] & out[s.v[i][2]] & out[s.v[i][3]]))
                pmg_draw_model(no[i]);
        }
    }
}
