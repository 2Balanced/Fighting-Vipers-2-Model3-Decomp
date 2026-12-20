/* FUNC 0x59524 0x84 */
typedef struct {
    char pad[0x4];
    float a;   /* 0x4 */
    float b;   /* 0x8 */
    float c;   /* 0xC */
    float d;   /* 0x10 */
    float e;   /* 0x14 */
} T;

extern void mtx_push(float);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern void mtx_rot_z_back(int);
extern int pmg_draw_model();
extern void mtx_pop(void);

void F_59524(T *p)
{
    float v[4];

    v[3] = p->e - p->d;
    mtx_push(v[3]);
    mtx_translate(p->d, p->a, p->b);
    mtx_scale(v[3], p->c, p->c);
    mtx_rot_z_back(0x4000);
    pmg_draw_model(0x12d6);
    mtx_pop();
}
