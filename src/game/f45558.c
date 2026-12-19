/* FUNC 0x45558 0x7C */
typedef struct {
    char pad[0xC3C];
    float a[32];   /* 0xC3C */
    float b[32];   /* 0xCBC */
    float c[32];   /* 0xD3C */
} Globals;

register Globals *g asm("r14");
register Globals *h asm("r15");

extern void F_2034C(void *, int, int);

void F_45558(void)
{
    F_2034C(&g->c, 0x20, 0);
    F_2034C(&h->c, 0x20, 0);
    F_2034C(&g->b, 0x20, 0);
    F_2034C(&h->b, 0x20, 0);
    F_2034C(&g->a, 0x20, 0);
    F_2034C(&h->a, 0x20, 0);
}
