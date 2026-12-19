/* FUNC 0x6CBAC 0xF8 */
typedef struct {
    short *p;
    float f;
    float g;
} Rec;

extern void F_5648(void);
extern void F_1FC0(void);
extern void F_213C(void);
extern void F_67874(void);
extern void F_678AC(int);
extern void F_67834(void);
extern void F_2610(float, float, float);
extern void F_24B0(int);
extern void F_2430(int);
extern void F_23B0(int);
extern void F_6B3C(int);
extern void F_201C(void);
extern void F_56BC(void);
extern float D_581468, D_58146C, D_581470;
extern unsigned short D_580ECA, D_580EC6, D_580EC2;
extern unsigned char D_58FD9F;
extern int D_580D64;
extern Rec D_75E5C[], D_75FA0[];

void F_6CBAC(void)
{
    short *p, *q;

    F_5648();
    F_1FC0();
    F_213C();
    F_67874();
    F_678AC(3);
    F_67834();
    F_2610(D_581468, D_58146C, D_581470);
    F_24B0(D_580ECA << 8);
    F_2430(D_580EC6 << 8);
    F_23B0((D_580EC2 << 8) - 0x4000);
    p = D_75E5C[D_58FD9F].p;
    q = D_75FA0[D_58FD9F].p;
    if (p[D_580D64] != -1)
        F_6B3C(p[D_580D64]);
    if (q[D_580D64] != -1)
        F_6B3C(q[D_580D64]);
    F_201C();
    F_56BC();
}
