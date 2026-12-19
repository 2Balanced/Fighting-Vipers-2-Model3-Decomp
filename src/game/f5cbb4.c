/* FUNC 0x5CBB4 0x98 */
/* RODATA 0xB11C8 */
typedef struct {
    char pad[0x44];
    float f44;              /* 0x44 */
    float f48;              /* 0x48 */
    float f4c;              /* 0x4C */
    float f50;              /* 0x50 */
    float f54;              /* 0x54 */
    char pad2[0x11];
    unsigned char b69;      /* 0x69 */
    unsigned char b6a;      /* 0x6A */
    unsigned char b6b;      /* 0x6B */
} SomeStruct;

extern unsigned char D_581892;
extern SomeStruct *D_58FD90;
extern void F_67AA4(float, float);
extern void F_679C0(float);
extern void F_67A08(float, float);
extern void F_67AC8(int, int, int, float, float, float);
extern void F_67834(void);

void F_5CBB4(void)
{
    SomeStruct *p;

    D_581892 = 0;
    F_67AA4(0.0f, 0.0f);
    p = D_58FD90;
    F_679C0(p->f44);
    F_67A08(p->f48, p->f4c);
    F_67AC8(p->b69, p->b6a, p->b6b, p->f50, p->f54, p->f50);
    F_67834();
}
