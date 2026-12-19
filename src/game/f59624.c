/* FUNC 0x59624 0x84 */
typedef struct {
    float a;                       /* 0x0 */
    float b;                       /* 0x4 */
    char pad[0xC - 0x8];
    float c;                       /* 0xC */
    float d;                       /* 0x10 */
    float e;                       /* 0x14 */
} T;

extern void F_1FC0(void);
extern void F_2610(float, float, float);
extern void F_25E8(float, float, float);
extern void F_23B0(int);
extern int F_6B3C();
extern void F_201C(void);

void F_59624(T *t)
{
    float v = t->e - t->d;

    F_1FC0();
    F_2610(t->a, t->b, t->d);
    F_25E8(t->c, t->c, v);
    F_23B0(-0x4000);
    F_6B3C(0x12d6);
    F_201C();
}
