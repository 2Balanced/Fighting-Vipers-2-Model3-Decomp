/* FUNC 0x595A8 0x7C */
typedef struct {
    float a;        /* 0x0 */
    char pad[0x8 - 0x4];
    float b;        /* 0x8 */
    float c;        /* 0xC */
    float d;        /* 0x10 */
    float e;        /* 0x14 */
} S;

extern void F_1FC0(void);
extern void F_2610(float, float, float);
extern void F_25E8(float, float, float);
extern int F_6B3C();
extern void F_201C(void);

void F_595A8(S *s)
{
    float diff;

    diff = s->e - s->d;
    F_1FC0();
    F_2610(s->a, s->d, s->b);
    F_25E8(s->c, diff, s->c);
    F_6B3C(0x12d6);
    F_201C();
}
