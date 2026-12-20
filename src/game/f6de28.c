/* FUNC 0x6DE28 0x108 */
typedef struct {
    char pad0[4];
    unsigned char b4, b5, b6, b7, b8, b9, bA, bB, bC, bD, bE, bF, b10, b11, b12, b13; /* 0x4 */
} Setup;

extern Setup D_120520;
extern unsigned char D_580D75, D_580D76, D_580D77, D_580D78, D_580D79, D_580D7A;
extern unsigned char D_580D7B, D_580D7C, D_580D7D, D_580D7E, D_580D7F, D_580D80, D_580D83;
extern unsigned char D_58FD9B;
extern void save_bookkeep_assignment(void);

void F_6DE28(void)
{
    D_58FD9B = 0;
    D_120520.b4 = D_580D7C;
    D_120520.b9 = D_580D7E;
    D_120520.b5 = D_580D7A;
    D_120520.b7 = D_580D78;
    D_120520.bA = D_580D77;
    D_120520.bB = D_580D75;
    D_120520.bD = D_580D79;
    D_120520.bE = D_580D7F;
    D_120520.bF = D_580D7B;
    D_120520.b10 = D_580D83;
    D_120520.b11 = D_580D80;
    D_120520.b12 = D_580D7D;
    D_120520.b13 = D_580D76;
    save_bookkeep_assignment();
}
