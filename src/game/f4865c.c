/* FUNC 0x4865C 0x1C */
typedef struct {
    char pad[0x48];
    int a;          /* 0x48 */
    int b;          /* 0x4C */
    char pad2[0x14];
    short c;        /* 0x64 */
    char pad3[0x54];
    unsigned char d; /* 0xBA */
} G;

register G *g asm("r14");

void F_4865C(void)
{
    g->d = 0;
    g->c = 0;
    g->b = g->a;
}
