/* FUNC 0x4AF70 0x84 */
/* RODATA 0xA1C20 */
typedef struct {
    char pad[0x1C];
    float f1c;                    /* 0x1C */
    float f20;                    /* 0x20 */
    float f24;                    /* 0x24 */
    char pad2[0xF00 - 0x28];
    float fF00;                   /* 0xF00 */
    char pad3[0xF08 - 0xF04];
    float fF08;                   /* 0xF08 */
} Globals;

register Globals *g asm("r14");

extern unsigned char F_4B04C(short);

void F_4AF70(short a, float b)
{
    g->f1c = g->fF00 * -b;
    g->f24 = g->fF08 * -b;
    if (a < 0) {
        g->f20 = -0.03f;
    } else {
        if (F_4B04C(a) == 0) {
            g->f1c = 0.0f;
            g->f24 = 0.0f;
            g->f20 = 0.03f;
        }
    }
}
