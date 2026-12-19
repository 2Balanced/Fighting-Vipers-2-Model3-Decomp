/* FUNC 0x64780 0x20 */
typedef struct { unsigned int flags; } Globals;
register Globals *g asm("r14");

unsigned char F_64780(unsigned char x)
{
    if (g->flags & 0x40000000) {
        if (x & 0xC0)
            return x ^ 0xC0;
    }
    return x;
}
