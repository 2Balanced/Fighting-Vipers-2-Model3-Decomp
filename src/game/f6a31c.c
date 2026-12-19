/* FUNC 0x6A31C 0x44 */
typedef struct { char pad[0xE2]; unsigned char fe2; } P;
extern P *D_7515C;
extern unsigned char D_580B49, D_580B48, D_580B4C[], D_58FD9B;

void F_6A31C(void)
{
    D_7515C->fe2 = 0x22;
    D_580B49 = 0;
    D_580B48 = 0;
    D_580B4C[D_580B48] = 0;
    D_58FD9B = 1;
}
