/* FUNC 0x50658 0x2C */
/* RODATA 0xA2368 */
extern int D_FF980000;

typedef struct {
    float f;
    int i;
    short s1;
    short s2;
} S;

void F_50658(S *p)
{
    p->f = 1.0f;
    p->i = D_FF980000;
    p->s1 = 0;
    p->s2 = 0;
}
