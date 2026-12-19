/* FUNC 0x53E08 0x6C */
typedef struct {
    int *p0;
    int p1;
    int p2;
    int p3;
    int p4;
    int p5;
} Src;

extern int D_580CF4, D_580CFC, D_580D00, D_580D08, D_580D0C;
extern short D_580D04;
extern void F_53F94(int, int, int, Src *);

void F_53E08(int a, int b, int c, Src *s)
{
    unsigned short v = *(unsigned short *)s->p0;

    D_580CFC = s->p1;
    D_580D08 = s->p2;
    D_580D00 = s->p3;
    D_580D0C = s->p4;
    D_580CF4 = s->p5;
    D_580D04 = v;
    F_53F94(a, b, c, s);
}
