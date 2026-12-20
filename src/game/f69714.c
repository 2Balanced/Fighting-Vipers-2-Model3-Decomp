/* FUNC 0x69714 0x6A4 */
/* RODATA 0xB24A8 */
/* F_69714, F_697B0 and F_69BCC: one file, they share one constant pool. */
typedef struct {
    char pad0[0xA];
    short a;                       /* 0xA */
    short b;                       /* 0xC */
    char padE[0x10 - 0xE];
    float x;                       /* 0x10 */
    float y;                       /* 0x14 */
    float z;                       /* 0x18 */
    char pad1C[0xC6];
    unsigned char e2;              /* 0xE2 */
    char padE3[0x29A - 0xE3];
    short s29A;                    /* 0x29A */
} P;

typedef struct {
    short a, b;
} Ent;

typedef struct {
    int w0, w4, w8, wC;
} Pad;                             /* 0x10 */

extern P *D_7515C;
extern signed char D_580B49[], D_580B48;
extern unsigned char D_58FD9B, D_58145A;
extern signed char D_580B4C[];
extern short D_580B52, D_580B50;
extern short D_580B5C[], D_580B54[];
extern float D_580B70;
extern int D_58FD54;
extern Pad D_3179CC[];
extern const Ent D_B2230[];
extern void F_69DB8(void), F_69FC8(void);
extern void pmg_push_state(void), pmg_pop_state(void);
extern void F_679DC(float, float, float);
extern void F_679C0(float);
extern void F_67A08(float, float);
extern void F_678AC(int), F_67834(void);
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_turn_y(short);
extern void pmg_draw_model(int);

void F_69714(void)
{
    P *p = D_7515C;

    p->a = 0;
    p->b = 0;
    p->s29A = 0x2000;
    p->e2 = 0;
    D_580B49[0] = 0;
    D_580B48 = 0;
    D_580B52 = 0;
    D_580B50 = 0;
    p->x = 0.0f;
    p->y = 1.0f;
    p->z = 5.0f;
    D_580B5C[0] = 0;
    D_580B54[0] = 0;
    D_580B4C[0] = 1;
    D_58FD9B = 1;
}

void F_697B0(void)
{
    int lo = 0, hi = 0;
    int n = D_58145A != 1;

    switch (D_580B48) {
    case 0:
        lo = 1;
        hi = 0x1E;
        break;
    case 1:
    case 2:
        lo = 1;
        hi = 0x1F;
        break;
    case 3:
        lo = 0x1E;
        hi = 0x1F;
        break;
    }
    if (D_580B54[D_580B48] == 0) {
        if (D_3179CC[n].w0 & 0x200) {
            D_580B50 = -0x1000;
            D_580B49[0] = -1;
        } else if (D_3179CC[n].w0 & 0x100) {
            D_580B50 = 0x1000;
            D_580B49[0] = 1;
        } else if (D_3179CC[n].w0 & 0x800) {
            D_580B52 = -0x1000;
            D_580B49[0] = -1;
        } else if (D_3179CC[n].w0 & 0x400) {
            D_580B52 = 0x1000;
            D_580B49[0] = 1;
        }
    }
    D_580B54[D_580B48] += D_580B50;
    if (D_580B54[D_580B48] == 0x4000 || D_580B54[D_580B48] == -0x4000) {
        D_580B54[D_580B48] += 0x8000;
        D_580B4C[D_580B48] += D_580B49[0];
        if (D_580B4C[D_580B48] < lo)
            D_580B4C[D_580B48] = hi;
        if (D_580B4C[D_580B48] > hi)
            D_580B4C[D_580B48] = lo;
        D_580B49[0] = 0;
    } else if (D_580B54[D_580B48] == 0)
        D_580B50 = 0;
    D_580B5C[D_580B48] += D_580B52;
    if (D_580B5C[D_580B48] == 0x4000 || D_580B5C[D_580B48] == -0x4000) {
        D_580B5C[D_580B48] += 0x8000;
        D_580B4C[D_580B48] += D_580B49[0];
        if (D_580B4C[D_580B48] < lo)
            D_580B4C[D_580B48] = hi;
        if (D_580B4C[D_580B48] > hi)
            D_580B4C[D_580B48] = lo;
        D_580B49[0] = 0;
    } else if (D_580B5C[D_580B48] == 0)
        D_580B52 = 0;
    F_69DB8();
    if (D_58FD54 <= 0x80)
        F_69FC8();
    if (D_3179CC[n].w8 & 0xE0) {
        switch (D_B2230[D_580B4C[D_580B48]].a) {
        case 0x125C:
            D_580B48--;
            break;
        case 0x12C4:
            F_69FC8();
            break;
        default:
            D_580B54[D_580B48] = D_580B5C[D_580B48] = 0;
            D_580B50 = D_580B52 = 0;
            D_580B48++;
            D_580B54[D_580B48] = D_580B5C[D_580B48] = 0;
            D_580B4C[D_580B48] = D_580B48 == 3 ? 0x1E : D_580B4C[D_580B48 - 1];
            break;
        }
    } else if (D_3179CC[n].w8 & 0x10) {
        if (D_580B48 > 0)
            D_580B48--;
    }
}

void F_69BCC(void)
{
    unsigned char i;

    pmg_push_state();
    F_679DC(0, 0, -1.0f);
    F_679C0(1.0f);
    F_67A08(0, 1.0f);
    F_678AC(3);
    F_67834();
    mtx_push();
    i = 0;
    if (D_580B70 <= 0.0)
        D_580B70 += 0.01;
    while (i <= D_580B48) {
        mtx_identity();
        switch (i) {
        case 0:
            mtx_translate(D_580B70 - 1.0, 1.0f, 0);
            break;
        case 1:
            mtx_translate(D_580B70 + 0.0, 1.0f, 0);
            break;
        case 2:
            mtx_translate(D_580B70 + 1.0, 1.0f, 0);
            break;
        }
        mtx_turn_y(-0x8000);
        pmg_draw_model(D_B2230[D_580B4C[i]].a);
        i++;
    }
    mtx_pop();
    pmg_pop_state();
}
