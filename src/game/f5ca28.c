/* FUNC 0x5CA28 0x18C */
/* RODATA 0xB11A8 */
typedef struct {
    char pad0[0x48];
    float f48;                     /* 0x48 */
    float f4C;                     /* 0x4C */
    char pad50[0x69 - 0x50];
    unsigned char b69;             /* 0x69 */
    unsigned char b6A;             /* 0x6A */
    unsigned char b6B;             /* 0x6B */
} Obj;

extern unsigned char D_581892;
extern Obj *D_58FD90;
extern float D_580D54;
extern void F_67AA4(float, float);
extern void F_67A08(float, float);
extern void F_67AC8(int, int, int, float, float, float);
extern void F_67834(void), F_3B500(void), F_3B534(void), F_5CBB4(void);

void F_5CA28(void)
{
    Obj *o = D_58FD90;

    switch (D_581892) {
    case 1:
        F_67AA4(0, D_580D54);
        F_67A08(1.0f, 1.0f);
        F_67AC8(0xFF, 0xFF, 0xFF, D_580D54, 0, 0);
        F_67834();
        D_580D54 += 0.1;
        if (D_580D54 > 1.0) {
            D_581892 = 0;
            F_3B500();
            F_3B534();
        }
        break;
    case 2:
        F_67AA4(0, D_580D54);
        F_67A08(o->f48, o->f4C);
        F_67AC8(o->b69, o->b6A, o->b6B, D_580D54, 0, 0);
        F_67834();
        D_580D54 -= 0.1;
        if (D_580D54 <= 0.0)
            F_5CBB4();
        break;
    }
}
