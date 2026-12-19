/* FUNC 0x73720 0x44 */
typedef struct {
    char pad[0xE2];
    unsigned char fe2;              /* 0xE2 */
} P;

typedef struct {
    int flags;                      /* 0x0 */
} S;

typedef struct {
    int f0;                         /* 0x0 */
} G;

register G *g asm("r14");
register G *h asm("r15");

extern P *D_7515C;
extern S *D_75130;
extern unsigned int D_5813F0;

/* D_75130->flags is read before the store to D_5813F0: GCC 2.7 assumes a
   struct field never overlaps a plain global, so it may schedule it there.
   As `*(int *)p` the load would have to wait. */
void F_73720(void)
{
    D_7515C->fe2 = 5;
    D_5813F0 &= ~0x20;
    D_75130->flags &= ~2;
    g->f0 = 0;
    h->f0 = 0;
}
