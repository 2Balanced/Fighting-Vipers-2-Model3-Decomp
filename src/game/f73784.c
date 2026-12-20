/* FUNC 0x73784 0x1EC */
typedef struct {
    float x, y, z;                 /* 0x0 */
    float s;                       /* 0xC */
    int w10;                       /* 0x10 */
    unsigned short h14;            /* 0x14 */
    unsigned short h16, h18, h1A;  /* 0x16 */
} Node;

typedef struct {
    char pad0[4];
    Node **list;                   /* 0x4 */
    char pad8[0x20 - 8];
    unsigned short h20;            /* 0x20 */
    char pad22[4];
    unsigned short h26;            /* 0x26 */
} Stage;

typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
} Info;

extern unsigned char D_580F00, D_580DDA;
extern short D_580DD2;
extern Stage *D_580DF0;
extern Info *D_580DF8;
extern float D_2928F0, D_2928F4, D_2928F8, D_2928FC;
extern unsigned short D_292904, D_292906, D_292908;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_turn_z(int), mtx_turn_y(int), mtx_turn_x(int);
extern void F_67B18();
extern void pmg_draw_model();
extern void F_67168(void), draw_model_12d4_twice(void);
extern void F_74248(Stage *);

void F_73784(void)
{
    Stage *st = D_580DF0;
    Node **p = st->list;

    for (; *p != 0; p++) {
        if (st->h20 == 6 && D_580DD2 <= 0x68)
            break;
        mtx_push();
        mtx_identity();
        if (D_580F00 & 1) {
            mtx_translate((*p)->x + D_2928F4, (*p)->y + D_2928F8, (*p)->z + D_2928FC);
            mtx_turn_z((*p)->h1A + D_292904);
            mtx_turn_y((*p)->h18 + D_292906);
            mtx_turn_x((*p)->h16 + D_292908);
            {
                float s = (*p)->s * D_2928F0;

                mtx_scale(s, s, s);
            }
        } else {
            mtx_translate((*p)->x, (*p)->y, (*p)->z);
            mtx_turn_z((*p)->h1A);
            mtx_turn_y((*p)->h18);
            mtx_turn_x((*p)->h16);
            {
                float s = (*p)->s;

                mtx_scale(s, s, s);
            }
        }
        if ((*p)->w10 == 1)
            F_67B18(0, D_580DF8->b8 * 8, -1);
        pmg_draw_model((*p)->h14);
        mtx_pop();
    }
    if ((st->h26 == 0x15 || st->h26 == 0x16) && st->h20 != 6)
        F_67168();
    F_74248(st);
    if (D_580DDA != 0)
        draw_model_12d4_twice();
}
