/* FUNC 0x42060 0x24 */
/* RODATA 0xA1544 */
typedef struct {
    char pad0[0x1C];
    float f1c;      /* 0x1C */
    char pad1[4];
    float f24;      /* 0x24 */
} Globals;

register Globals *g asm("r14");

void F_42060(void *a, void *b, char **c)
{
    char *p = *c + 4;

    g->f1c = 0.0f;
    g->f24 = 0.0f;
    *c = p;
}
