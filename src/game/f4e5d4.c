/* FUNC 0x4E5D4 0x24 */
typedef struct {
    char pad[0x5E];
    unsigned short f5E;        /* 0x5E   */
    char pad2[0x19D0];
    unsigned short f1A30;      /* 0x1A30 */
    char pad3[0x461F];
    unsigned char b6051;       /* 0x6051 */
} G;

register G *g asm("r14");

short F_4E5D4(short x)
{
    unsigned short a = g->f1A30;
    unsigned short b = g->f5E;

    g->b6051 = 3;
    return x + (a - b);
}
