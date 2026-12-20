/* FUNC 0x54718 0x84 */
extern void mtx_push(void);
extern void mtx_identity(void);
extern void mtx_turn_y(short);
extern void mtx_mul(void *);
extern void mtx_store(void *);
extern void mtx_pop(void);

void F_54718(void *a, void *b, short c)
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
