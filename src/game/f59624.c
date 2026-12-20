/* FUNC 0x59624 0x84 */
typedef struct {
    float a;                       /* 0x0 */
    float b;                       /* 0x4 */
    char pad[0xC - 0x8];
    float c;                       /* 0xC */
    float d;                       /* 0x10 */
    float e;                       /* 0x14 */
} T;

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_rot_x_back(int);
extern int pmg_draw_model();
extern void mtx_pop(void);

void F_59624(T *t)
{
    float v = t->e - t->d;

    mtx_push();
    mtx_translate(t->a, t->b, t->d);
    mtx_scale(t->c, t->c, v);
    mtx_rot_x_back(-0x4000);
    pmg_draw_model(0x12d6);
    mtx_pop();
}
