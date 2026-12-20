/* FUNC 0x43AC8 0x20 */
/* RODATA 0xA13D8 */
typedef struct {
    char pad[0x1A24];
    float f;
} Globals;

register Globals *g asm("r14");

/* How much larger the balls of the part that strikes become (0x1A24 of the fighter), by the second
   byte of the command. */
const float D_A13D8[] = {1.0, 1.2, 1.5, 0.8, 0.5};

char *F_43AC8(char *p)
{
    g->f = D_A13D8[(unsigned char)p[1]];
    return p + 4;
}
