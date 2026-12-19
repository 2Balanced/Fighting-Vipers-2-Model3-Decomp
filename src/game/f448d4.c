/* FUNC 0x448D4 0x28 */
/* RODATA 0xA15A4 */
typedef struct {
    char pad[0xC0];
    int c0;                         /* 0xC0 */
} S75124;

typedef struct {
    char pad[0xA4];
    float f_a4;                     /* 0xA4 */
} G;

register G *g asm("r14");
extern S75124 *D_75124;

float F_448D4(void)
{
    float v = 0;

    if (D_75124->c0 != 0)
        v = g->f_a4;
    return v;
}
