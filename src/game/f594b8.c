/* FUNC 0x594B8 0x6C */
extern void F_1FC0(float *);
extern void F_2610(float, float, float);
extern void F_25E8(float, float, float);
extern int F_6B3C();
extern void F_201C(void);

void F_594B8(float *v)
{
    F_1FC0(v);
    F_2610(v[0], v[1], v[2]);
    F_25E8(v[3], v[3], v[3]);
    F_6B3C(0x12D5);
    F_201C();
}
