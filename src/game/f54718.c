/* FUNC 0x54718 0x84 */
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_turn_y(short);
extern void mtx_mul(void *);
extern void mtx_store(void *);
extern void mtx_pop(void);

/* Copies 28 matrices turned by the angle c. */
void turn_pose(void *a, void *b, short c)
{
    int i;

    mtx_push();
    mtx_identity();
    mtx_turn_y(c);
    for (i = 0; i <= 27; i++, a += 0x30, b += 0x30) {
        mtx_push();
        mtx_mul(a);
        mtx_store(b);
        mtx_pop();
    }
    mtx_pop();
}
