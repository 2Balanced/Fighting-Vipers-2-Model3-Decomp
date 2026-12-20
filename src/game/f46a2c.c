/* FUNC 0x46A2C 0x34 */
extern void mtx_push(void);
extern void F_46A60(void *);
extern void mtx_pop(void);

register void *g14 asm("r14");
register void *g15 asm("r15");

void F_46A2C(void)
{
    mtx_push();
    F_46A60(g14);
    F_46A60(g15);
    mtx_pop();
}
