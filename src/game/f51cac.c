/* FUNC 0x51CAC 0xDC */
/* RODATA 0xA24C8 */
typedef struct Key {
    char pad0[0x24];
    int n24;                        /* 0x24 */
    int n28;                        /* 0x28 */
    int n2C;                        /* 0x2C */
    char pad30[0x54 - 0x30];
    struct Key *p54;                /* 0x54 */
    struct Key *p58;                /* 0x58 */
    struct Key *p5C;                /* 0x5C */
    char pad60[0x6C - 0x60];
    unsigned short s6C;             /* 0x6C */
    unsigned short s6E;             /* 0x6E */
    unsigned short s70;             /* 0x70 */
} Key;

extern float F_55778(Key *p, int n, float x);
extern void mtx_turn_z(int);
extern void mtx_turn_y(int);
extern void mtx_turn_x(int);

void F_51CAC(Key *k, float t)
{
    int v;

    v = F_55778(k->p5C, k->n2C, t) * 10430.378851790503;
    k->s70 = v;
    mtx_turn_z(v);
    v = F_55778(k->p58, k->n28, t) * 10430.378851790503;
    k->s6E = v;
    mtx_turn_y(v);
    v = F_55778(k->p54, k->n24, t) * 10430.378851790503;
    k->s6C = v;
    mtx_turn_x(v);
}
