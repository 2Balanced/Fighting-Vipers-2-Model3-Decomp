/* FUNC 0x6B5C8 0x70 */
/* RODATA 0xB25D0 */
typedef struct {
    char pad0[0x98];
    float target;                      /* 0x98 */
    char pad1[0x1AC4 - 0x9C];
    float current;                     /* 0x1AC4 */
    char pad2[0x60A2 - 0x1AC8];
    unsigned char step;                /* 0x60A2 */
} Globals;

register Globals *g asm("r14");

void F_6B5C8(void)
{
    if (g->current - g->target > 0.001) {
        if (g->step != 0)
            g->step--;
    } else if (g->current - g->target < -0.001) {
        if (g->step != 16)
            g->step++;
    }
}
