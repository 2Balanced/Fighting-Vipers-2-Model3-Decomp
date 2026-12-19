/* FUNC 0x6D3E8 0x18 */
typedef struct {
    char pad[0x30];
    unsigned char flag;             /* 0x30 = D_120550 */
} T_120520;

extern T_120520 D_120520;

void F_6D3E8(void)
{
    D_120520.flag ^= 1;
}
