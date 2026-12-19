/* FUNC 0x5024C 0xB0 */
/* RODATA 0xA2320 */
extern void F_1FC0(void);
extern void F_213C(void);
extern void F_81F4(short);
extern void F_81B0(short);
extern void F_8DA4(float *, float, float, float);
extern void F_201C(void);
extern float D_581100, D_581104, D_581108;

void F_5024C(short a, short b)
{
    float out[3];

    F_1FC0();
    F_213C();
    F_81F4(b);
    F_81B0(a);
    F_8DA4(out, 0.0f, 0.0f, 1.0f);
    D_581100 = out[0];
    D_581104 = out[1];
    D_581108 = out[2];
    F_201C();
}
