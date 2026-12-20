/* FUNC 0x64CB0 0xC4 */
/* RODATA 0xB1CF8 */
typedef struct {
    short v;      /* 0x0 */
    short a;      /* 0x2 */
    short b;      /* 0x4 */
} Rec;

extern Rec D_B1A38[];
extern unsigned char D_58FD9F;
extern float D_580D58;

extern void mtx_push(void);
extern void mtx_move_y(float);
extern void mtx_scale_x(float);
extern void mtx_scale_z(float);
extern void pmg_draw_model(int);
extern void mtx_pop(void);

void F_64CB0(void)
{
    if (D_B1A38[D_58FD9F].v >= 0) {
        mtx_push();
        switch (D_58FD9F) {
        case 1:
            mtx_move_y(-0.018f);
            break;
        case 10:
        case 11:
            mtx_move_y(-0.01f);
            break;
        }
        mtx_scale_x(D_580D58);
        mtx_scale_z(D_580D58);
        pmg_draw_model(D_B1A38[D_58FD9F].v);
        mtx_pop();
    }
}
