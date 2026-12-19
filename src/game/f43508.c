/* FUNC 0x43508 0x58 */
typedef struct {
    char pad0[0x8C];
    unsigned short *p;          /* 0x8C */
    char pad1[0x1A2A - 0x90];
    unsigned short out;         /* 0x1A2A */
} G;

register G *g asm("r14");

void *F_43508(void *arg)
{
    unsigned short *p = g->p;
    unsigned short v = *(unsigned short *)((char *)arg + 2);

    switch (v) {
    case 0x7ffe: v = p[0]; break;
    case 0x7ffd: v = p[1]; break;
    case 0x7ffc: v = p[0x17]; break;
    case 0x7ffb: v = p[0xF]; break;
    }

    g->out = v;
    return (char *)arg + 4;
}
