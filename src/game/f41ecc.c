/* FUNC 0x41ECC 0x38 */
typedef struct {
    char pad0[0xAE];
    unsigned short fae;     /* 0xAE */
    char pad1[0xE8 - 0xB0];
    unsigned int fe8;       /* 0xE8 */
    char pad2[0x1A75 - 0xEC];
    unsigned char f1a75;    /* 0x1A75 */
    char pad3[0x604A - 0x1A76];
    unsigned short f604a;   /* 0x604A */
} Globals;

register Globals *g asm("r14");

void F_41ECC(void *a, void *b, char **c)
{
    char *p = *c;
    unsigned short v = *(unsigned short *)(p + 4);

    if (g->f1a75 == 4 || !(g->fe8 & 2)) {
        g->fae = v;
        g->f604a = 0;
    }
    p += 8;
    *c = p;
}
