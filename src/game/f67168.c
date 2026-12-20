/* FUNC 0x67168 0x41C */
/* RODATA 0xB2008 */
/* One source file in the original, so the constants share one .rodata pool: the double 1.5 of
   F_67408 sits 8-aligned from 0xB2008, after F_67168's table and 10.0f. */
typedef struct {
    float x, y, z;
} Vec;                             /* 0xC */

typedef struct {
    float x, y, z;
    unsigned short a, b;
} Rec;                             /* 0x10 */

typedef struct {
    char pad[2];
    unsigned short v;
} Ctl;

typedef struct {
    char pad0[0xE2];
    unsigned char bE2;             /* 0xE2 */
    char padE3[0xEC - 0xE3];
    float mEC[12];                 /* 0xEC */
    float m11C[12];                /* 0x11C */
} Obj;

extern Ctl D_5819F8;
extern char D_82C00[];
extern Obj *D_7515C;
extern unsigned char D_58145A, D_581895;
extern float D_5819BC[12];
extern Vec D_27988C[9][8];
extern unsigned int D_5810D8;
extern float D_5810EC, D_5810F0, D_5810F4, D_5810F8;

extern void mtx_push(void);
extern void mtx_pop(void);
extern void mtx_load(float *);
extern void mtx_store(float *);
extern void mtx_mul(float *);
extern void mtx_scale(float, float, float);
extern void mtx_translate(float, float, float);
extern double tan_angle(int);
extern void mtx_turn_y(int);
extern void mtx_turn_z(int);
extern void mtx_point_to(Vec *, float, float, float);
extern void pmg_draw_model(int);
extern int F_567AC();
extern void F_6738C(int, Vec *);
extern void F_67408(int, Vec *, unsigned char *);

void F_67168(void)
{
    Rec arr[4] = {
        { 919.8f, 34.9f, 2813.6f, 0, 2459 },
        { 858.3f, 31.2f, 2800.9f, 16384, 2459 },
        { 762.5f, 31.2f, 2834.0f, 32768, 2459 },
        { 792.1f, 34.9f, 2920.1f, 49152, 2459 }
    };
    unsigned char i;

    for (i = 0; i <= 3; i++) {
        mtx_push();
        mtx_translate(arr[i].x, arr[i].y, arr[i].z);
        mtx_scale(10.0f, 10.0f, 10.0f);
        mtx_turn_y(arr[i].a + (D_5819F8.v << 7));
        mtx_turn_z(0x2000);
        pmg_draw_model(arr[i].b);
        mtx_pop();
    }
}

int F_67248(void)
{
    int r;

    r = F_567AC(D_82C00);
    return r;
}

/* Draws nine models of the stage, each if its box (eight corners in D_27988C) is in view. */
void F_67274(void)
{
    Obj *o;

    mtx_store(D_5819BC);
    o = D_7515C;
    mtx_push();
    if (D_58145A == 3 && o->bE2 == 3 && D_581895 != 0)
        mtx_load(o->m11C);
    else
        mtx_load(o->mEC);
    mtx_mul(D_5819BC);
    F_6738C(0x65A, D_27988C[0]);
    F_6738C(0x654, D_27988C[1]);
    F_6738C(0x657, D_27988C[2]);
    F_6738C(0x64F, D_27988C[3]);
    F_6738C(0x651, D_27988C[4]);
    F_6738C(0x659, D_27988C[5]);
    F_6738C(0x653, D_27988C[6]);
    F_6738C(0x656, D_27988C[7]);
    F_6738C(0x64E, D_27988C[8]);
    mtx_pop();
}

/* Draws model a unless all eight corners of its box at b lie beyond one edge of the view.
   v is an unsigned char: as an int the `and` takes its operands the other way round. The
   declaration inside the function hides the prototype: the original clears cr1 before this call
   (no prototype in scope) but not before F_67168's. */
void F_6738C(int a, Vec *b)
{
    extern void pmg_draw_model();
    unsigned char buf[8];
    int i;
    unsigned char v;

    F_67408(8, b, buf);
    v = 0xff;
    for (i = 0; i < 8; i++)
        v = buf[i] & v;
    if (v == 0) {
        mtx_push();
        mtx_load(D_5819BC);
        pmg_draw_model(a);
        mtx_pop();
    }
}

/* Writes for each of the n points at v which edges of the view it lies beyond. */
void F_67408(int n, Vec *v, unsigned char *out)
{
    Vec p;
    float w;
    float h = (D_5810F8 - D_5810F0) / (D_5810F4 - D_5810EC);
    float k = tan_angle(D_5810D8 >> 1) * 1.5;
    float x, y, z;
    int i;
    unsigned char c;

    w = 1.0f;
    for (i = 0; i < n; i++) {
        mtx_point_to(&p, v->x, v->y, v->z);
        v++;
        z = p.z;
        x = -p.x / (z * k);
        y = -p.y / (z * k);
        c = 0;
        if (z > 0)
            c = 0x1F;
        if (x < -w)
            c |= 1;
        if (w < x)
            c |= 2;
        if (y < -h)
            c |= 8;
        if (h < y)
            c |= 4;
        *out++ = c;
    }
}
