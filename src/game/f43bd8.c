/* FUNC 0x43BD8 0x44 */
typedef struct {
    int w0;                          /* 0x0 */
    char pad1[0x10 - 0x4];
    float x;                         /* 0x10 */
    float y;                         /* 0x14 */
    float z;                         /* 0x18 */
    char pad2[0x6C - 0x1C];
    int w6C;                         /* 0x6C */
    char pad3[0x94 - 0x70];
    float ax;                        /* 0x94 */
    float ay;                        /* 0x98 */
    float az;                        /* 0x9C */
    char pad4[0x1A72 - 0xA0];
    unsigned char flag;              /* 0x1A72 */
} G;

register G *g asm("r14");

void F_43BD8(int a, int b)
{
    if (!(a & 0x20000000)) {
        g->y = g->ay;
        if (!(g->flag & 1)) {
            g->x = g->ax;
            g->z = g->az;
        }
        a |= 0x20000000;
    }
    a |= 0x10000000;
    g->w0 = a;
    b |= 0x8000000;
    g->w6C = b;
}
