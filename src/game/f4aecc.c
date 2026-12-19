/* FUNC 0x4AECC 0xA4 */
/* RODATA 0xA1C18 */
typedef struct {
    char pad0[0x10];
    float x;                 /* 0x10 */
    float y;                 /* 0x14 */
    float z;                 /* 0x18 */
    char pad1[0x54];
    int flags;               /* 0x70 */
    char pad2[0xE88];
    int state;               /* 0xEFC */
    char pad3[0xC];
    float a;                 /* 0xF0C */
    float b;                 /* 0xF10 */
    float c;                 /* 0xF14 */
    char pad4[0x4];
    float d;                 /* 0xF1C */
    char pad5[0x4];
    float e;                 /* 0xF24 */
    short f;                 /* 0xF28 */
    unsigned char g;         /* 0xF2A */
    char pad6[0xAD9];
    float h;                 /* 0x1A04 */
    char pad7[0x20];
    unsigned short i;        /* 0x1A28 */
    char pad8[0x4];
    short j;                 /* 0x1A2E */
} Globals;

register Globals *g asm("r14");
extern float D_581400;

void F_4AECC(void)
{
    float v;

    g->g = 3;
    g->d = g->h + D_581400;
    v = (g->d - g->y) / g->j;
    g->flags &= ~0x10;
    g->f = g->i - 1;
    g->state |= 0x100;
    g->a = g->x;
    g->b = g->y;
    g->c = g->z;
    g->e = v;
}
