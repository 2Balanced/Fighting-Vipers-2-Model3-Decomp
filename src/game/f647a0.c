/* FUNC 0x647A0 0x510 */
/* RODATA 0xB1CB8 */
/* DATA 0x2797BC */
typedef struct {
    float x, y, z;
} Vec;

typedef struct {
    char pad0[0x10];
    float f10, f14, f18;           /* 0x10 */
    char pad1C[0xC0 - 0x1C];
    int wC0;                       /* 0xC0 */
    char padC4[0xE2 - 0xC4];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0xEC - 0xE3];
    float mEC[12];                 /* 0xEC */
    float m11C[12];                /* 0x11C */
} Cam;

extern const float D_B1BB4[];
extern const int D_B1C20[], D_B1C34[], D_B1C48[], D_B1C5C[], D_B1C70[], D_B1C84[], D_B1C98[];
extern unsigned char D_58FD9F, D_58145A, D_581895, D_2797A8;
extern int D_581738;
extern float D_580D58, D_5813F8, D_581400, D_2797A4;
extern Cam *D_7515C, *D_75124;
extern void mtx_push(void), mtx_pop(void), F_653BC(void);
extern void mtx_load(float *);
extern void mtx_vec_to(Vec *, float, float, float);
extern void F_67408(int, float *, unsigned char *);

/* The eight corners of a box, seen from the middle of its floor. */
float D_2797BC[] = {
    -1.0, 0, -1.0, -1.0, 0, 1.0, 1.0, 0, 1.0, 1.0, 0, -1.0, -1.0, 1.0, -1.0, -1.0, 1.0, 1.0,
    1.0, 1.0, 1.0, 1.0, 1.0, -1.0,
};

void F_647A0(void)
{
    float v[4][2] = { { 0, -6.0f }, { -6.0f, 0 }, { 0, 6.0f }, { 6.0f, 0 } };
    Vec d;
    float p[24];
    unsigned char idx[4][4] = { { 0, 3, 7, 4 }, { 1, 0, 4, 5 }, { 2, 1, 5, 4 }, { 3, 2, 6, 7 } };
    unsigned char out[8];
    Cam *cam = D_7515C;
    float cx, cz, x, z;
    unsigned int i;

    D_581738 = 0;
    D_580D58 = D_5813F8 / 6.0;
    cx = cam->f10;
    cz = cam->f18;
    mtx_push();
    if (D_58145A == 3 && D_7515C->bE2 == 3 && D_581895 != 0)
        mtx_load(D_7515C->m11C);
    else
        mtx_load(cam->mEC);
    mtx_vec_to(&d, 0, 0, -1.0f);
    for (i = 0; i < 8; i++) {
        p[i * 3] = D_2797BC[i * 3] * D_5813F8;
        p[i * 3 + 1] = D_2797BC[i * 3 + 1] * D_581400;
        p[i * 3 + 2] = D_2797BC[i * 3 + 2] * D_5813F8;
    }
    F_67408(8, p, out);
    mtx_pop();
    for (i = 0; i < 4; i++) {
        z = D_580D58 * v[i][1] * D_B1BB4[D_58FD9F] - cz;
        z += D_2797A4;
        x = D_580D58 * v[i][0] * D_B1BB4[D_58FD9F] - cx;
        x += D_2797A4;
        if (x * v[i][0] + z * v[i][1] > 0.0f
            && (out[idx[i][0]] & out[idx[i][1]] & out[idx[i][2]] & out[idx[i][3]]) == 0) {
            D_581738 |= D_B1C20[i];
            D_581738 &= ~D_B1C84[i];
        } else {
            D_581738 &= ~D_B1C20[i];
            D_581738 |= D_B1C84[i];
        }
    }
    for (i = 0; i < 4; i++) {
        if (D_75124->wC0 & D_B1C98[i])
            D_581738 |= D_B1C70[i];
    }
    F_653BC();
    if (D_2797A8 == 0) {
        for (i = 0; i < 4; i++) {
            x = p[i * 3] - D_2797A4 - cx;
            z = p[i * 3 + 2] - D_2797A4 - cz;
            if (x * p[i * 3] + z * p[i * 3 + 2] > 0.0f && (out[i] & out[i + 4]) == 0)
                D_581738 |= D_B1C34[i];
        }
    } else {
        for (i = 0; i < 4; i++)
            D_581738 |= D_B1C34[i];
    }
    for (i = 0; i < 4; i++) {
        if ((D_581738 & D_B1C5C[i]) && (D_581738 & D_B1C5C[i + 1])) {
            D_581738 &= ~D_B1C34[i];
            D_581738 |= D_B1C48[i];
        }
    }
}
