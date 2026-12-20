/* FUNC 0x595A8 0x7C */
typedef struct {
    float a;        /* 0x0 */
    char pad[0x8 - 0x4];
    float b;        /* 0x8 */
    float c;        /* 0xC */
    float d;        /* 0x10 */
    float e;        /* 0x14 */
} S;

extern void mtx_push(void);
extern void mtx_translate(float, float, float);
extern void mtx_scale(float, float, float);
extern int pmg_draw_model();
extern void mtx_pop(void);

void F_595A8(S *s)
{
    float diff;

    diff = s->e - s->d;
    mtx_push();
    mtx_translate(s->a, s->d, s->b);
    mtx_scale(s->c, diff, s->c);
    pmg_draw_model(0x12d6);
    mtx_pop();
}
