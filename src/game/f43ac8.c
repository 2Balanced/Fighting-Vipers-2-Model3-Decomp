/* FUNC 0x43AC8 0x20 */
typedef struct {
    char pad[0x1A24];
    float f;
} Globals;

register Globals *g asm("r14");
extern float D_A13D8[];

char *F_43AC8(char *p)
{
    g->f = D_A13D8[(unsigned char)p[1]];
    return p + 4;
}
