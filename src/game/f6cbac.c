/* FUNC 0x6CBAC 0xF8 */
typedef struct {
    short *p;
    float f;
    float g;
} Rec;

extern void pmg_push_state(void);
extern void mtx_push(void);
extern void mtx_identity(void);
extern void F_67874(void);
extern void F_678AC(int);
extern void F_67834(void);
extern void mtx_translate(float, float, float);
extern void mtx_rot_z_back(int);
extern void mtx_rot_y_back(int);
extern void mtx_rot_x_back(int);
extern void pmg_draw_model(int);
extern void mtx_pop(void);
extern void pmg_pop_state(void);
extern float D_581468, D_58146C, D_581470;
extern unsigned short D_580ECA, D_580EC6, D_580EC2;
extern unsigned char D_58FD9F;
extern int D_580D64;
extern Rec D_75E5C[], D_75FA0[];

void F_6CBAC(void)
{
    short *p, *q;

    pmg_push_state();
    mtx_push();
    mtx_identity();
    F_67874();
    F_678AC(3);
    F_67834();
    mtx_translate(D_581468, D_58146C, D_581470);
    mtx_rot_z_back(D_580ECA << 8);
    mtx_rot_y_back(D_580EC6 << 8);
    mtx_rot_x_back((D_580EC2 << 8) - 0x4000);
    p = D_75E5C[D_58FD9F].p;
    q = D_75FA0[D_58FD9F].p;
    if (p[D_580D64] != -1)
        pmg_draw_model(p[D_580D64]);
    if (q[D_580D64] != -1)
        pmg_draw_model(q[D_580D64]);
    mtx_pop();
    pmg_pop_state();
}
