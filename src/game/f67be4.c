/* FUNC 0x67BE4 0xCC */
typedef struct {
    int w0;                        /* 0x0 */
    char pad4[0x8 - 0x4];
    signed char b8;                /* 0x8 */
    char pad9[0xB8 - 0x9];
    unsigned char bB8;             /* 0xB8 */
    char padB9[0xEFA - 0xB9];
    signed char bEFA;              /* 0xEFA */
    char padEFB[0xF38 - 0xEFB];
    int wF38;                      /* 0xF38 */
    int wF3C;                      /* 0xF3C */
    char padF40[0xF44 - 0xF40];
    int wF44;                      /* 0xF44 */
    char buf[0x54];                /* 0xF48 */
    char padF9C[0x19C9 - 0xF9C];
    signed char b19C9;             /* 0x19C9 */
    signed char b19CA;             /* 0x19CA */
} G;

register G *g asm("r14");

extern unsigned char D_58145C, D_581452, D_58145F;
extern unsigned char D_5817FF;
extern void *D_862A4[];
extern void F_67CB0(void);
extern void F_68248(int, char *, void *);

void F_67BE4(void)
{
    if (D_58145C == 1 || D_581452 == 3)
        goto reset;
    if (D_58145F == (1 << g->b8))
        return;
reset:
    g->wF44 = 0;
    g->wF38 = 0;
    g->wF3C = 0;
    g->bEFA = 0;
    g->b19CA = 0;
    g->b19C9 = 0;
    g->w0 = g->w0 & ~2;
    F_67CB0();
    D_5817FF = 0;
    F_68248(0x18, g->buf, D_862A4[g->bB8]);
}
