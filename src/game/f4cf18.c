/* FUNC 0x4CF18 0x4C */
typedef struct {
    char pad[0x7C];
    int n;                          /* 0x7C */
} G14;

typedef struct {
    char pad[0x1AE8];
    int a;                          /* 0x1AE8 */
    char pad2[0x1AF4 - 0x1AEC];
    int b;                          /* 0x1AF4 */
} G15;

register G14 *g asm("r14");
register G15 *h asm("r15");

extern void F_4CE54(void);
extern void F_4CE18(void);

void F_4CF18(void)
{
    if (g->n < 0 && !(h->a & 0x20000) && !(h->b & 0x4000000))
        F_4CE54();
    else
        F_4CE18();
}
