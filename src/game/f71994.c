/* FUNC 0x71994 0x198 */
/* RODATA 0xB41B0 */
/* F_71994 and F_71A40: one source file in the original, so their float
   constants share one .rodata pool (the double 0.2 of F_71A40 sits 8-aligned
   from 0xB41B0, after F_71994's 1.0f). */
extern unsigned short D_580E2A, D_5818CA;
extern float D_581800, D_581804;
extern unsigned int D_591D14;
extern unsigned short D_5813F4;
extern float D_580D88, D_2928C0;

typedef struct {
    char pad[0xC];
    unsigned short c;              /* 0xC */
} S_7515C;

extern S_7515C *D_7515C;

extern int abs(int);
extern void F_67A08(float, float);
extern void F_679C0(float);
extern void F_67BA4(unsigned short, int, int);
extern void F_67834(void);

void F_71994(void)
{
    short v;

    v = (D_580E2A & 0x7F) - 0x40;
    v = abs(v);
    D_5818CA = v * 0x100 - 0x2000;
    F_67A08(D_581800, 1.0f);
    F_679C0(D_581804);
    F_67BA4(D_5818CA, D_7515C->c - 0x8000, 0);
    F_67834();
}

void F_71A40(void)
{
    if (D_591D14 & 0x4000000)
        return;
    D_580D88 += D_2928C0;
    if (D_580D88 > 0.5) {
        D_2928C0 = -0.01f;
        D_580D88 = 0.5f;
    }
    if (D_580D88 < 0.2) {
        D_2928C0 = 0.01f;
        D_580D88 = 0.2f;
    }
    F_67A08(D_580D88, 1.0f);
    F_679C0(D_580D88);
    F_67BA4(D_5813F4, D_7515C->c - 0x8000, 0);
    F_67834();
}
