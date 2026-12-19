/* FUNC 0x43808 0x24 */
typedef struct {
    char pad[0x19DC];
    int val;              /* 0x19DC */
    char pad2[0x97];
    unsigned char flag;   /* 0x1A77 */
} G;

register G *g asm("r14");

int F_43808(int x)
{
    if (g->flag == 0)
        g->val = x;
    g->flag++;
    return x + 8;
}
