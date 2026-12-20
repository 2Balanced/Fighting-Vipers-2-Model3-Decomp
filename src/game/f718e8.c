/* FUNC 0x718E8 0xAC */
/* RODATA 0xB41AC */
/* DATA 0x2928BC */
extern unsigned short D_5818CA;
extern float D_581800, D_581804;

typedef struct {
    char pad[0xC];
    unsigned short c;
} S_7515C;

extern S_7515C *D_7515C;

extern void F_67A08(float, float);
extern void F_679C0(float);
extern void F_67BA4(unsigned short, int, int);
extern void F_67834(void);

short D_2928BC = 256;

void F_718E8(void)
{
    if ((short)D_5818CA > 0x2000)
        D_2928BC = -0x100;
    if ((short)D_5818CA < -0x2000)
        D_2928BC = 0x100;
    D_5818CA += D_2928BC;
    F_67A08(D_581800, 1.0f);
    F_679C0(D_581804);
    F_67BA4(D_5818CA, D_7515C->c - 0x8000, 0);
    F_67834();
}
