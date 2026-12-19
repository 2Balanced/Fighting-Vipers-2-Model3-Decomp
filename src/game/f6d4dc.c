/* FUNC 0x6D4DC 0x18 */
typedef struct {
    char pad[0x3A];
    unsigned char flag;    /* 0x3A */
} S_120520;

extern S_120520 D_120520;

void F_6D4DC(void)
{
    D_120520.flag ^= 1;
}
