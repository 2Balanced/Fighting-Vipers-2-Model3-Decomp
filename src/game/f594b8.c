/* FUNC 0x594B8 0x6C */
extern void mtx_push(float *);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern int pmg_draw_model();
extern void mtx_pop(void);

void F_594B8(float *v)
{
    mtx_push(v);
    mtx_translate(v[0], v[1], v[2]);
    mtx_scale(v[3], v[3], v[3]);
    pmg_draw_model(0x12D5);
    mtx_pop();
}
