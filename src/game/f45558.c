/* FUNC 0x45558 0x7C */
typedef struct {
    char pad[0xC3C];
    float a[32];   /* 0xC3C */
    float b[32];   /* 0xCBC */
    float c[32];   /* 0xD3C */
} Globals;

register Globals *g asm("r14");
register Globals *h asm("r15");

extern void fill_word_block(void *, int, int);

void F_45558(void)
{
    fill_word_block(&g->c, 0x20, 0);
    fill_word_block(&h->c, 0x20, 0);
    fill_word_block(&g->b, 0x20, 0);
    fill_word_block(&h->b, 0x20, 0);
    fill_word_block(&g->a, 0x20, 0);
    fill_word_block(&h->a, 0x20, 0);
}
