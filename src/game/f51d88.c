/* FUNC 0x51D88 0x138 */
/* RODATA 0xA24D0 */
typedef struct Key {
    char pad0[0x18];
    int n18;
    int n1C;
    int n20;
    int n24;
    int n28;
    int n2C;
    char pad30[0x18];
    struct Key *p48;
    struct Key *p4C;
    struct Key *p50;
    struct Key *p54;
    struct Key *p58;
    struct Key *p5C;
    float f60;
    float f64;
    float f68;
    short s6C;
    short s6E;
    short s70;
} Key;

extern float F_55778(Key *, int, float);
extern void F_2610(float, float, float);
extern void F_8238(int);
extern void F_81F4(int);
extern void F_81B0(int);

void F_51D88(Key *k, float t)
{
    float a, b, c;
    int v;

    a = F_55778(k->p48, k->n18, t);
    k->f60 = a;
    b = F_55778(k->p4C, k->n1C, t);
    k->f64 = b;
    c = F_55778(k->p50, k->n20, t);
    k->f68 = c;
    F_2610(a, b, c);

    v = F_55778(k->p5C, k->n2C, t) * 10430.378851790503;
    k->s70 = v;
    F_8238(v);

    v = F_55778(k->p58, k->n28, t) * 10430.378851790503;
    k->s6E = v;
    F_81F4(v);

    v = F_55778(k->p54, k->n24, t) * 10430.378851790503;
    k->s6C = v;
    F_81B0(v);
}
