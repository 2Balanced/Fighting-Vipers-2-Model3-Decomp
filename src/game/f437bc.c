/* FUNC 0x437BC 0x4C */
/* RODATA 0xA1574 */
typedef struct {
    char pad[2];
    unsigned char flag;   /* 0x2 */
    float x;              /* 0x4 */
    float y;              /* 0x8 */
    float z;              /* 0xC */
} Src;

typedef struct {
    char pad[0x10C];
    float a;                              /* 0x10C */
    char pad1[0x1B9 - 0x110];
    unsigned char flag;                   /* 0x1B9 */
    char pad2[0x1A08 - 0x1BA];
    float b;                              /* 0x1A08 */
    char pad3[0x1A18 - 0x1A0C];
    float c;                              /* 0x1A18 */
    float d;                              /* 0x1A1C */
} G;

register G *g asm("r14");
extern float D_5813E8;

Src *F_437BC(Src *s)
{
    float z, t;

    g->flag = s->flag;
    z = s->z;
    t = z * D_5813E8;
    g->b = z + 1.0f;
    g->a = -t;
    g->c = s->x;
    g->d = s->y;
    return s + 1;
}
