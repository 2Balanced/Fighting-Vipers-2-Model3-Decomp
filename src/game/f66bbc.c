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
extern void mtx_push(void), mtx_pop(void);
extern void mtx_load(float *), mtx_store(float *);
extern void mtx_translate(float, float, float);
extern void F_67408(int, Vec *, unsigned char *);
extern void mtx_turn_x(int), mtx_turn_y(int), mtx_turn_z(int);
extern void pmg_draw_model(int);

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

    mtx_push();
    if (D_58145A == 3 && p->e2 == 3 && D_581895 != 0)
        mtx_load(p->m11C);
    else
        mtx_load(p->mEC);
    all = 0xFF;
    mtx_translate(x, y, z);
    F_67408(8, v, out);
    mtx_pop();
    for (i = 0; i < 8; i++)
        all &= out[i];
    mtx_push();
    mtx_translate(x, y, z);
    mtx_turn_x(a);
    mtx_turn_y(b);
    mtx_turn_z(a);
    mtx_store(D_5819BC);
    if (all == 0) {
        pmg_draw_model(0x716);
        mtx_load(D_5819BC);
        mtx_translate(0.3f, 4.0f, 0);
        mtx_turn_y(D_5819F8.v << 13);
        pmg_draw_model(0x72F);
        mtx_load(D_5819BC);
        mtx_translate(-16.8f, 1.85f, -0.8f);
        mtx_turn_z(D_5819F8.v << 13);
        pmg_draw_model(0x72B);
    }
    mtx_load(D_5819BC);
    mtx_translate(5.0f, -3.3f, 0);
    pmg_draw_model(0x721);
    mtx_pop();
}
