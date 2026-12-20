/* FUNC 0x73970 0x1C8 */
/* The file this came from does not include the header that reserves r12 for `cur`, so
   one more register is free than usual; the loop pass counts them (F_73970 only). */
/* FLAGS -O2 -mcpu=603 -ffixed-44 -ffixed-45 -ffixed-52 -ffixed-53 -ffixed-54 -ffixed-55 -ffixed-56 -ffixed-57 -ffixed-58 -ffixed-59 -ffixed-60 -ffixed-61 -ffixed-62 -ffixed-63 -fcall-used-46 -fcall-used-47 -fcall-used-48 -fcall-used-49 -fcall-used-50 -fcall-used-51 */
typedef struct {
    float x, y, z;                 /* 0x0 */
    float s;                       /* 0xC */
    int w10;                       /* 0x10 */
    unsigned short h14;            /* 0x14 */
    unsigned short h16, h18, h1A;  /* 0x16 */
} Node;

typedef struct {
    char pad0[8];
    Node **list;                   /* 0x8 */
    char padC[0x20 - 0xC];
    unsigned short h20;            /* 0x20 */
} Stage;

typedef struct {
    char pad0[8];
    signed char b8;                /* 0x8 */
} Info;

extern unsigned char D_580E08, D_292916, D_580F00;
extern Stage *D_580DF0;
extern Info *D_580DF8;
extern Node *D_293494[];
extern float D_2928F0, D_2928F4, D_2928F8, D_2928FC;
extern unsigned short D_292904, D_292906, D_292908;
extern void mtx_push(void), mtx_pop(void), mtx_identity(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_turn_z(int), mtx_turn_y(int), mtx_turn_x(int);
extern void F_67B18();
extern void pmg_draw_model();

void F_73970(void)
{
    Node **p = D_580DF0->list;

    if (D_580E08 == 0)
        return;
    if (D_292916 != 0 && D_580DF0->h20 == 0xB)
        p = D_293494;
    while (*p != 0) {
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
        p++;
    }
}
