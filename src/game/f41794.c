/* FUNC 0x41794 0x24 */
typedef struct {
    char pad[0x50];
    int f50;        /* 0x50 */
    char pad2[0x5A];
    short fAE;      /* 0xAE */
    char pad3[0x5F9A];
    short f604A;    /* 0x604A */
} Globals;

register Globals *g asm("r14");

void F_41794(int a, int b, int **p)
{
    int v = *p;

    g->f50 = 0x0B000000;
    g->fAE = 0;
    g->f604A = 0;
    *p = v + 4;
}
