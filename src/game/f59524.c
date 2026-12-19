/* FUNC 0x59524 0x84 */
typedef struct {
    char pad[0x4];
    float a;   /* 0x4 */
    float b;   /* 0x8 */
    float c;   /* 0xC */
    float d;   /* 0x10 */
    float e;   /* 0x14 */
} T;

extern void F_1FC0(float);
extern void F_2610(float, float, float);
extern void F_25E8(float, float, float);
extern void F_24B0(int);
extern int F_6B3C();
extern void F_201C(void);

void F_59524(T *p)
{
    float v[4];

    v[3] = p->e - p->d;
    F_1FC0(v[3]);
    F_2610(p->d, p->a, p->b);
    F_25E8(v[3], p->c, p->c);
    F_24B0(0x4000);
    F_6B3C(0x12d6);
    F_201C();
}
