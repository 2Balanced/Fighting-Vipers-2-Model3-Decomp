/* FUNC 0x48E18 0x58 */
/* RODATA 0xA1B08 */
typedef struct {
    char pad[0x4A];
    unsigned short a;               /* 0x4A */
    unsigned char b;                /* 0x4C */
    char pad2[0x58 - 0x4D];
    float f;                        /* 0x58 */
    char pad3[0x5E - 0x5C];
    short s;                        /* 0x5E */
    char pad4[0xBA - 0x60];
    unsigned char c;                /* 0xBA */
} G;

register G *g asm("r14");
extern void F_48DE4(void);

void F_48E18(void)
{
    if (g->b == 7) {
        F_48DE4();
        if (g->a != 0) {
            g->s = 15;
            g->c = 0;
            g->f = 15.0f;
        }
    }
}
