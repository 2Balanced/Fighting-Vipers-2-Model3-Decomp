/* FUNC 0x43BBC 0x1C */
typedef struct {
    char pad[0x5FAC];
    unsigned int flags;      /* 0x5FAC */
    char pad2[8];
    unsigned short val;      /* 0x5FB8 */
} Globals;

typedef struct {
    char pad[2];
    unsigned short val;      /* 0x2 */
} Src;

register Globals *g asm("r14");

Src *F_43BBC(Src *s)
{
    g->val = s->val;
    g->flags |= 0x20;
    return s + 1;
}
