/* FUNC 0x55054 0x9C */
/* RODATA 0xA25D0 */
/* DATA 0x274FDC */
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_store(void *);
extern void mtx_turn_x(int);
extern void blend_matrix(void *, void *, void *, float, float, float);
extern void mtx_pop(void);
extern char blend_test_a[], blend_test_b[], blend_test_out[];

float blend_test_ratio = 0.5;
short adj_yang = 0;                /* only a debug window shows it: ADJ  YANG */

/* A test of blend_matrix that a debug window shows. Nothing calls it. */
void blend_test(void)
{
    mtx_push();
    mtx_identity();
    mtx_store(blend_test_a);
    mtx_turn_x(0x1555);
    mtx_store(blend_test_b);
    blend_matrix(blend_test_out, blend_test_a, blend_test_b, blend_test_ratio, 0.0f, 0.0f);
    mtx_pop();
}
