/* FUNC 0x48D1C 0x38 */
/* 0x48 and 0x4C hold a word that is also read by halves and by bytes
   (F_48DE4 copies 0x48 to 0x4C; F_48604 reads the first byte). */
typedef union {
    int w;
    struct { unsigned short hi, lo; } h;
    unsigned char b[4];
} Word;

typedef struct {
    char pad0[0x48];
    Word f48;               /* 0x48 */
    Word f4c;               /* 0x4C */
    char pad1[0xB0 - 0x50];
    unsigned short fb0;     /* 0xB0 */
    char pad2[0xBA - 0xB2];
    unsigned char fba;      /* 0xBA */
} Globals;

register Globals *g asm("r14");

void F_48D1C(void)
{
    if (g->f4c.b[0] == 0x0B)
        g->fb0 += g->f48.h.lo & 1;
    else
        g->fba = 0;
    g->f4c.w = g->f48.w;
}
