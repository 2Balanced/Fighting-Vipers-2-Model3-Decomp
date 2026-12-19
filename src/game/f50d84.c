/* FUNC 0x50D84 0x20 */
typedef struct {
    char pad[0xE2];
    unsigned char flag;   /* 0xE2 */
} S;

extern S *D_7515C;
extern unsigned char D_580CB9;

void F_50D84(void)
{
    D_580CB9 = D_7515C->flag;
    D_7515C->flag = 0;
}
