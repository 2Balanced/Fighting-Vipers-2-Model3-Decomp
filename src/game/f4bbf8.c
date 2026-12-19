/* FUNC 0x4BBF8 0x34 */
typedef struct {
    char pad0[0x1A8A];
    signed char f1a8a;      /* 0x1A8A */
} Globals;

register Globals *g asm("r14");

/* Takes a signed char: with an int parameter the extsb lands in r3. */
extern void F_43E84(signed char);

void F_4BBF8(void)
{
    signed char v = g->f1a8a;

    if (v)
        F_43E84(v);
}
