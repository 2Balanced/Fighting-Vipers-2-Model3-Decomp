/* FUNC 0x70080 0x50 */
typedef struct {
    char pad[0xB8];
    unsigned char idx;   /* 0xB8 */
} Thing;

extern Thing *D_75120, *D_7511C;
extern unsigned int D_11F024[];
extern unsigned int D_581438;

void F_70080(unsigned char c)
{
    Thing *p = c ? D_75120 : D_7511C;
    unsigned int *q = D_11F024 + p->idx;

    if (q[160] < D_581438)
        q[160] = D_581438;
}
